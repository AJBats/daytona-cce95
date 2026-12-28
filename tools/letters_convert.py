"""The spoken initials of the first Daytona USA on the Saturn (DUSA), for CCE's name entry.

usage: letters_convert.py <dusa extracted dir> <cce extracted dir> <out dir>
  Writes DAYTONA/LETTERS.SND under <out dir> and lists it in PATCHED.txt.

The name entry program had the menus' sounds, SELECT.SND (sound set 2). LETTERS.SND, sound set 8, has what it plays
of them, sequence bank 1 and tone bank 1, the effects' programs where they were, and in place of the menus' music, which it
doesn't play, the letters A to Z from DUSA's NAMD.BIN: tone bank 0, and songs 0-25 in sequence bank 0.
src/main/asm/DAT_06019788.s has the same places (sound_area_map_8). docs/spoken_initials.md.
"""
import os
import re
import struct
import sys

import numpy as np

from coach_convert import cce_level, loudness, split

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = 0xB000                           # where a sound file is loaded in sound RAM
NAMD_BASE, NAMD_TONES, NAMD_KEYS = 0x3000, 0x321C, 0x34B6
FIRST_LETTER = 3                        # DUSA's key for A
NOTE = 0x20                             # A's note in our bank
# SELECT.SND's: the banks we keep, and the recording of tone bank 1's voice 0, which only the menus play
SELECT_SONGS, SELECT_SONGS_SIZE, SELECT_TONES, SELECT_EFFECTS = 0x46100, 0x200, 0x46300, 0x70300
SELECT_TONES_SIZE = 0x2A000
VOICE, UNUSED_VOICE, UNUSED, UNUSED_END = 5, 0, 0x1337C, 0x1E270       # VOICE speaks CCE's line at the start


def areas():
    """{kind: (start, size)} of sound set 8."""
    text = open(os.path.join(ROOT, 'src', 'main', 'asm', 'DAT_06019788.s')).read()
    block = re.search(r'^sound_area_map_8:.*\n((?:\s+\.byte .*\n)+)', text, re.M)[1]
    b = bytes(int(x, 16) for x in re.findall(r'0x(\w\w)', block))
    return {b[i]: (int.from_bytes(b[i + 1:i + 4], 'big'), int.from_bytes(b[i + 5:i + 8], 'big')) for i in range(0, len(b) - 2, 8)}


def recording(namd, key):
    """A key of DUSA's name entry -> (8-bit samples, semitones under 44.1 kHz)."""
    tone, pitch = struct.unpack_from('>Hb', namd, NAMD_KEYS - NAMD_BASE + 8 * key)
    start, length = struct.unpack_from('>II', namd, NAMD_TONES - NAMD_BASE + 16 * tone)
    assert tone == key and start >> 24 == 0x80 and not length >> 31, f'key {key}: not the recording expected'
    at = (start & 0x7FFFF) - NAMD_BASE
    data = namd[at:at + length]
    assert len(data) == length, f'key {key}: runs past the file'
    return data, -(12 * (pitch >> 4) + (pitch & 15))


def song(i, data, down):
    """One note, as long as the recording."""
    gate = round(len(data) / (44100 * 2 ** (-down / 12)) * 960) + 24
    out = bytearray([0xB0, 0x20, 0, 0, 0xC0, 0, 0, 0xB0, 7, 127, 0, 0xB0, 10, 64, 2])
    out += split(gate, ((0x8B, 0x2000), (0x8A, 0x1000), (0x89, 0x800), (0x88, 0x200)))
    out += bytes([(gate % 0x200 >> 8) << 6, NOTE + i, 127, gate & 0xFF, 0, 0x83])
    return struct.pack('>4HII', 480, 1, 0x10, 8, gate + 2, 500000) + out


def letters(select, lines):
    """Tone bank 0 (one voice, a key for each letter) and sequence bank 0."""
    base = SELECT_TONES - BASE
    record, level = cce_level(select, base, [VOICE])        # as loud as CCE's own line
    level = min(max(round((float(np.mean([loudness(d) for d, _ in lines])) - level) / 0.375), 0), 255)
    first = struct.unpack_from('>H', select, base)[0]       # the mixer and the other tables, as CCE has them
    tables = select[base + first:base + struct.unpack_from('>H', select, base + 8)[0]]
    offsets = [o - first + 10 for o in struct.unpack_from('>4H', select, base)]
    bank = bytearray(struct.pack('>5H', *offsets, 10 + len(tables))) + tables + bytes([2, 0, len(lines) - 1, 0])
    at, samples = len(bank) + 32 * len(lines), bytearray()
    for i, (data, down) in enumerate(lines):
        sa = at + len(samples)
        r = bytearray(record)
        r[0:2] = bytes([NOTE + i] * 2)
        struct.pack_into('>4H', r, 2, 0x0010 | sa >> 16, sa & 0xFFFF, 0, len(data) - 1)
        r[0x0F], r[0x19], r[0x1A] = level, NOTE + i + down, 0
        bank += r
        samples += data + bytes(2 + (len(data) & 1))
    index, body = struct.pack('>H', len(lines)), bytearray()
    for i, line in enumerate(lines):
        body += bytes(len(body) & 1)
        index += struct.pack('>I', 2 + 4 * len(lines) + len(body))
        body += song(i, *line)
    return bytes(bank + samples), bytes(index + body), level


def menu_tones(select):
    """Tone bank 1 without the recording that the name entry doesn't play."""
    base = SELECT_TONES - BASE
    bank = bytearray(select[base:base + SELECT_TONES_SIZE])
    voices = struct.unpack_from('>6H', bank, 8)
    end = 0
    for v, at in enumerate(voices):
        for layer in range(bank[at + 2] + 1):
            r = at + 4 + 32 * layer
            flags, low, _, last = struct.unpack_from('>4H', bank, r + 2)
            start = (flags & 15) << 16 | low
            if v == UNUSED_VOICE:
                assert start == UNUSED and start + last < UNUSED_END
                struct.pack_into('>H', bank, r + 8, 0)
                continue
            assert start >= UNUSED_END or start + (last + 1) * (1 if flags & 0x10 else 2) <= UNUSED
            if start >= UNUSED_END:
                start -= UNUSED_END - UNUSED
                struct.pack_into('>2H', bank, r + 2, flags & ~15 | start >> 16, start & 0xFFFF)
            end = max(end, start + (last + 1) * (1 if flags & 0x10 else 2))
    del bank[UNUSED:UNUSED_END]
    return bytes(bank[:end + 2])


def convert(select, namd):
    lines = [recording(namd, FIRST_LETTER + i) for i in range(26)]
    places = areas()
    tones, songs, level = letters(select, lines)
    parts = {0x00: tones, 0x10: songs, 0x01: menu_tones(select),
             0x11: select[SELECT_SONGS - BASE:SELECT_SONGS - BASE + SELECT_SONGS_SIZE]}
    out = bytearray(select[:SELECT_EFFECTS - BASE])
    out[:] = bytes(len(out))
    out += select[SELECT_EFFECTS - BASE:]                   # the effects' programs, where they were
    taken = []
    for kind, data in parts.items():
        at, size = places[kind]
        assert len(data) <= size, f'area {kind:02X}: {len(data):X} bytes, and the map has {size:X}'
        assert at >= BASE and at + size <= SELECT_EFFECTS and not at & 1
        assert all(at + size <= a or at >= b for a, b in taken), f'area {kind:02X} is over another'
        taken.append((at, at + size))
        out[at - BASE:at - BASE + len(data)] = data
    return bytes(out), {k: len(v) for k, v in parts.items()}, level


def main():
    dusa, cce, out = sys.argv[1:4]
    select = open(os.path.join(cce, 'DAYTONA', 'SELECT.SND'), 'rb').read()
    namd = open(os.path.join(dusa, 'NAMD.BIN'), 'rb').read()
    data, sizes, level = convert(select, namd)
    name = 'DAYTONA/LETTERS.SND'
    with open(os.path.join(out, name), 'wb') as f:
        f.write(data)
    path = os.path.join(out, 'PATCHED.txt')
    names = open(path).read().split() if os.path.exists(path) else []
    with open(path, 'w') as f:
        f.write('\n'.join(sorted({*names, name})) + '\n')
    print(f'{name}: {len(data)} bytes; areas ' + ', '.join(f'{k:02X} {v:X}' for k, v in sizes.items()) + f'; level {level}')


if __name__ == '__main__':
    main()
