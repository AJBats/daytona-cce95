"""The voice of the first Daytona USA's (DUSA's) name entry on the Saturn, for CCE's: the opening line and the letters.

usage: letters_convert.py <dusa extracted dir> <cce extracted dir> <out dir>
  Writes DAYTONA/LETTERS.SND under <out dir> and lists it in PATCHED.txt.

The name entry program had the menus' sounds, SELECT.SND (sound set 2). LETTERS.SND, sound set 8, has what it plays
of them, sequence bank 1 and tone bank 1, where the opening line (song 4, voice 5) is DUSA's now. In place of the
menus' music, which it doesn't play, are the letters A to Z from DUSA's NAMD.BIN: tone bank 0, and songs 0-25 in sequence
bank 0. The effect programs are DUSA's for its name entry. src/main/asm/DAT_06019788.s has the same places
(sound_area_map_8). docs/spoken_initials.md has the measurements the numbers here are from.
"""
import math
import os
import re
import struct
import sys

from coach_convert import split, WAITS

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = 0xB000                           # where a sound file is loaded in sound RAM
NAMD_BASE, NAMD_TONES, NAMD_KEYS, NAMD_EFFECT = 0x3000, 0x321C, 0x34B6, 0x3AC0
OPENING, FIRST_LETTER = 0, 3            # DUSA's keys: the opening line, and A
# A key's pitch byte -> the slot's octave and FNS while DUSA speaks
DUSA_PITCH = {0xE6: (-2, 499), 0xF0: (-1, 53)}
NOTE = 0x20                             # A's note in our bank, and the opening line's
# SELECT.SND's: the banks we keep, and the recording of tone bank 1's voice 0, which only the menus play
SELECT_SONGS, SELECT_SONGS_SIZE, SELECT_TONES, SELECT_EFFECTS = 0x46100, 0x200, 0x46300, 0x70300
SELECT_TONES_SIZE = 0x2A000
UNUSED_VOICE, UNUSED, OPENING_SONG, OPENING_VOICE, OPENING_SAMPLE = 0, 0x1337C, 4, 5, 0x1E270

# How loud: DUSA's against the same music. The direct send 6 dB down, and the level (0.375 dB a step)
DIRECT, LEVEL = 6 << 5, 26
# DUSA sends the voice 6 dB louder to the effects than to the speakers, and has them back 24 dB down. Here the voice's own
# level takes part of that: 6 dB under the direct send, and back 12 dB down. 18 dB in all in both
SEND = 1 << 3 | 5
RETURNS = bytes([0xBF, 0xAF, 0xBF, 0xAF])       # effect outputs 0-3: level 5, left and right
# DUSA says everything twice: 256 steps of 1.134 ms later, 13 level steps (4.9 dB) softer; a channel's volume is 0.75 dB a step
ECHO_TICKS, LOUD, ECHO = round(256 * 1.134 * 0.96), 127, 121

EFFECTS, EFFECT_SIZE, EFFECT_HEADER = 2, 0x540, 0x40
# The effects' ring buffer: DUSA's has 32,768 samples, CCE's 16,384. Its four delay lines one behind the other fit with the
# wait before the reverb cut from 882 samples to 470 (10 ms)
WAIT, RING = 470, 0x4000
LINES = ((0x0000, 0x2B12, 0x0000), (0x52C0, 0x5632, 0x2B13), (0x33C0, 0x3E17, 0x2B13 + WAIT + 1),
         (0x43DC, 0x4C97, 0x2B13 + WAIT + 1 + 0xA58))           # DUSA's first and last sample, ours for the first
MUSIC_INPUTS = (9, 10)                  # the coefficients that let the CD's music into the effects; ours stays dry


def areas():
    """{kind: (start, size)} of sound set 8."""
    text = open(os.path.join(ROOT, 'src', 'main', 'asm', 'DAT_06019788.s')).read()
    block = re.search(r'^sound_area_map_8:.*\n((?:\s+\.byte .*\n)+)', text, re.M)[1]
    b = bytes(int(x, 16) for x in re.findall(r'0x(\w\w)', block))
    return {b[i]: (int.from_bytes(b[i + 1:i + 4], 'big'), int.from_bytes(b[i + 5:i + 8], 'big')) for i in range(0, len(b) - 2, 8)}


def recording(namd, key):
    """A key of DUSA's name entry -> (8-bit samples, semitones under 44.1 kHz)."""
    tone, pitch = struct.unpack_from('>HB', namd, NAMD_KEYS - NAMD_BASE + 8 * key)
    start, length = struct.unpack_from('>II', namd, NAMD_TONES - NAMD_BASE + 16 * tone)
    assert tone == key and start >> 24 == 0x80 and not length >> 31, f'key {key}: not the recording expected'
    at = (start & 0x7FFFF) - NAMD_BASE
    data = namd[at:at + length]
    assert len(data) == length, f'key {key}: runs past the file'
    octave, fns = DUSA_PITCH[pitch]
    return data, -12 * (octave + math.log2(1 + fns / 1024))


def song(bank, program, note, data, down):
    """The recording and its echo, a channel each."""
    gate = round(len(data) / (44100 * 2 ** (-down / 12)) * 960) + 24
    out = bytearray()
    for ch in (0, 1):
        out += bytes([0xB0 | ch, 0x20, bank, 0, 0xC0 | ch, program, 0])
    for ch, level in enumerate((LOUD, ECHO)):
        out += bytes([0xB0 | ch, 7, level, 0, 0xB0 | ch, 10, 64, 0])
    out[-1] = 2                         # the slots get the settings first
    for ch, wait in ((0, 0), (1, ECHO_TICKS)):
        out += split(gate, ((0x8B, 0x2000), (0x8A, 0x1000), (0x89, 0x800), (0x88, 0x200)))
        out += split(wait, WAITS)
        out += bytes([ch | (gate % 0x200 >> 8) << 6, note, 127, gate & 0xFF, wait & 0xFF])
    out.append(0x83)
    return struct.pack('>4HII', 480, 1, 0x10, 8, ECHO_TICKS + gate + 2, 500000) + out


def voice(record, note, at, data, down):
    """CCE's record of its opening line, for a recording at offset at of its bank."""
    r = bytearray(record)
    struct.pack_into('>4H', r, 2, 0x0010 | at >> 16, at & 0xFFFF, 0, len(data) - 1)
    r[0x0F], r[0x17], r[0x18] = LEVEL, SEND, DIRECT
    r[0x19] = note + round(down)
    r[0x1A] = round((round(down) - down) * 256) & 0xFF          # the key's fine tuning, 256ths of a semitone
    return bytes(r)


def opening_record(select):
    base = SELECT_TONES - BASE
    at = base + struct.unpack_from('>H', select, base + 8 + 2 * OPENING_VOICE)[0]
    assert select[at + 2] == 0, 'the opening line is not one recording'
    return at + 4 - base, select[at + 4:at + 36]


def set_returns(bank):
    mixer = struct.unpack_from('>H', bank, 0)[0]
    bank[mixer:mixer + len(RETURNS)] = RETURNS


def letters(select, lines):
    """Tone bank 0 (one voice, a key for each letter) and sequence bank 0."""
    base = SELECT_TONES - BASE
    record = opening_record(select)[1]
    first = struct.unpack_from('>H', select, base)[0]           # the mixer and the other tables, as CCE has them
    tables = select[base + first:base + struct.unpack_from('>H', select, base + 8)[0]]
    offsets = [o - first + 10 for o in struct.unpack_from('>4H', select, base)]
    bank = bytearray(struct.pack('>5H', *offsets, 10 + len(tables))) + tables + bytes([2, 0, len(lines) - 1, 0])
    set_returns(bank)
    at, samples = len(bank) + 32 * len(lines), bytearray()
    index, body = struct.pack('>H', len(lines)), bytearray()
    for i, (data, down) in enumerate(lines):
        bank += bytes([NOTE + i] * 2) + voice(record, NOTE + i, at + len(samples), data, down)[2:]
        samples += data + bytes(2 + (len(data) & 1))
        body += bytes(len(body) & 1)
        index += struct.pack('>I', 2 + 4 * len(lines) + len(body))
        body += song(0, 0, NOTE + i, data, down)
    return bytes(bank + samples), bytes(index + body)


def menu_banks(select, opening):
    """Tone bank 1 without the recording that the name entry doesn't play, and with DUSA's opening line; sequence bank 1."""
    base = SELECT_TONES - BASE
    bank = bytearray(select[base:base + SELECT_TONES_SIZE])
    for v, at in enumerate(struct.unpack_from('>6H', bank, 8)):
        for layer in range(bank[at + 2] + 1):
            flags, low, _, last = struct.unpack_from('>4H', bank, at + 4 + 32 * layer + 2)
            start = (flags & 15) << 16 | low
            if v == UNUSED_VOICE:
                assert start == UNUSED and start + last < OPENING_SAMPLE
                struct.pack_into('>H', bank, at + 4 + 32 * layer + 8, 0)
            elif v == OPENING_VOICE:
                assert start == OPENING_SAMPLE
            else:
                assert start + (last + 1) * (1 if flags & 0x10 else 2) <= UNUSED
    at, record = opening_record(select)
    bank[at:at + 32] = voice(record, NOTE, UNUSED, *opening)
    set_returns(bank)

    songs = bytearray(select[SELECT_SONGS - BASE:SELECT_SONGS - BASE + SELECT_SONGS_SIZE])
    offsets = struct.unpack_from('>5I', songs, 2)
    assert songs[:2] == b'\0\5' and offsets[OPENING_SONG] == max(offsets), 'not the sequence bank expected'
    songs = songs[:offsets[OPENING_SONG]] + song(1, OPENING_VOICE, NOTE, *opening)
    return bytes(bank[:UNUSED]) + opening[0] + bytes(2), bytes(songs)


def effect(namd):
    """DUSA's effect program for its name entry, in the memory CCE has for one."""
    e = bytearray(namd[NAMD_EFFECT - NAMD_BASE:NAMD_EFFECT - NAMD_BASE + 0x500])
    used = {struct.unpack_from('>H', e, 0x106 + 8 * s)[0] >> 2 & 31 for s in range(128)
            if struct.unpack_from('>H', e, 0x104 + 8 * s)[0] & 0x6000}          # the steps that reach the memory
    for i in used:
        a = struct.unpack_from('>H', e, 0x80 + 2 * i)[0]
        new = [a - first + ours for first, last, ours in LINES if first <= a <= last]
        assert len(new) == 1 and new[0] + 1 < RING, f'address {a:X} is in no delay line'
        struct.pack_into('>H', e, 0x80 + 2 * i, new[0])
    for i in MUSIC_INPUTS:
        assert e[2 * i:2 * i + 2] == b'\x7f\xf8', "not DUSA's effect program"
        e[2 * i:2 * i + 2] = b'\0\0'
    return bytes(e)


def convert(select, namd):
    tones, songs = letters(select, [recording(namd, FIRST_LETTER + i) for i in range(26)])
    menu_tones, menu_songs = menu_banks(select, recording(namd, OPENING))
    parts = {0x10: songs, 0x00: tones, 0x11: menu_songs, 0x01: menu_tones}
    out = bytearray(SELECT_EFFECTS - BASE) + select[SELECT_EFFECTS - BASE:]     # the effect programs, where they were
    for i in range(EFFECTS):
        at = SELECT_EFFECTS - BASE + i * EFFECT_SIZE
        assert out[at:at + 7] == b'sel dly', 'the effect program is not where it was'
        out[at + EFFECT_HEADER:at + EFFECT_SIZE] = effect(namd)
    taken, places = [], areas()
    for kind, data in parts.items():
        at, size = places[kind]
        assert len(data) <= size, f'area {kind:02X}: {len(data):X} bytes, and the map has {size:X}'
        assert at >= BASE and at + size <= SELECT_EFFECTS and not at & 1
        assert all(at + size <= a or at >= b for a, b in taken), f'area {kind:02X} is over another'
        taken.append((at, at + size))
        out[at - BASE:at - BASE + len(data)] = data
    return bytes(out), {k: len(v) for k, v in parts.items()}


def main():
    dusa, cce, out = sys.argv[1:4]
    select = open(os.path.join(cce, 'DAYTONA', 'SELECT.SND'), 'rb').read()
    namd = open(os.path.join(dusa, 'NAMD.BIN'), 'rb').read()
    data, sizes = convert(select, namd)
    name = 'DAYTONA/LETTERS.SND'
    with open(os.path.join(out, name), 'wb') as f:
        f.write(data)
    path = os.path.join(out, 'PATCHED.txt')
    names = open(path).read().split() if os.path.exists(path) else []
    with open(path, 'w') as f:
        f.write('\n'.join(sorted({*names, name})) + '\n')
    print(f'{name}: {len(data)} bytes; areas ' + ', '.join(f'{k:02X} {v:X}' for k, v in sizes.items()))


if __name__ == '__main__':
    main()
