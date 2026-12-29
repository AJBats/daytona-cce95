"""The announcer's "You placed ... eighth", a file for each place.

usage: place_voices.py <cce extracted dir> <out dir>
  Writes DAYTONA/G01.SND to G40.SND under <out dir> and lists them in PATCHED.txt.

CCE's GOAL.SND has the words for all the places, 471,978 bytes, and the results stood silent while the drive read them. Each of
these has "You placed" and the one or two words of its place, 36 to 50 KB; the first three also have the ending's two lines.
The race asks for the place's file by its name (src/race/hud/game_over_letters.c). They take the place of sound set 7:
src/main/asm/DAT_06019788.s has where the parts go (sound_area_map_7).
"""
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = 0xB000                   # where a sound file is loaded in sound RAM
SONGS_AT, SONGS_SIZE = 0x7CE80, 0x143A          # GOAL.SND's sequence bank 0 and tone bank 1
TONES_AT, TONES_SIZE = 0x1155E, 0x6B922
YOU_PLACED, ENDING, PLACE = 4, (2, 3), 4        # songs; a place's is PLACE + the place
VOICES = 29


def areas():
    """{kind: (start, size)} of sound set 7."""
    text = open(os.path.join(ROOT, 'src', 'main', 'asm', 'DAT_06019788.s')).read()
    block = re.search(r'^sound_area_map_7:.*\n((?:\s+\.byte .*\n)+)', text, re.M)[1]
    b = bytes(int(x, 16) for x in re.findall(r'0x(\w\w)', block))
    return {b[i]: (int.from_bytes(b[i + 1:i + 4], 'big'), int.from_bytes(b[i + 5:i + 8], 'big')) for i in range(0, len(b) - 2, 8)}


def voices_of(songs, song):
    """The voices a song asks for: its program changes, before the first note."""
    p = struct.unpack_from('>I', songs, 2 + 4 * song)[0]
    p += struct.unpack_from('>H', songs, p + 4)[0]
    found = set()
    while songs[p] >= 0x80 and songs[p] != 0x83:
        kind = songs[p] >> 4
        if kind == 0xC:
            found.add(songs[p + 1])
        p += {0xB: 4, 0xC: 3}.get(kind, 1)
    assert found, f'song {song}: no voice'
    return found


def tones(bank, wanted):
    """The bank with the recordings of the wanted voices only, one behind the other; the others' notes play a sample of silence."""
    first = min(struct.unpack_from('>H', bank, 8 + 2 * v)[0] for v in range(VOICES))
    records = []
    for v in range(VOICES):
        at = struct.unpack_from('>H', bank, 8 + 2 * v)[0]
        records += [(v, at + 4 + 32 * n) for n in range(bank[at + 2] + 1)]
    head = max(at for _, at in records) + 32
    assert first < head
    out = bytearray(bank[:head + (head & 1)]) + bytes(4)
    for v, at in records:
        flags, low, loop, last = struct.unpack_from('>4H', bank, at + 2)
        size = (last + 1) * (1 if flags & 0x10 else 2)
        start = (flags & 15) << 16 | low
        if v in wanted:
            new, data = len(out), bank[start:start + size]
            assert len(data) == size
            out += data + bytes(2 + (size & 1))
        else:
            new, loop, last = len(bank[:head + (head & 1)]), 0, 0
        struct.pack_into('>4H', out, at + 2, flags & ~15 | new >> 16, new & 0xFFFF, loop, last)
    return bytes(out)


def main():
    cce, out = sys.argv[1:3]
    goal = open(os.path.join(cce, 'DAYTONA', 'GOAL.SND'), 'rb').read()
    songs = goal[SONGS_AT - BASE:SONGS_AT - BASE + SONGS_SIZE]
    bank = goal[TONES_AT - BASE:TONES_AT - BASE + TONES_SIZE]
    places = areas()
    names, sizes = [], []
    for place in range(1, 41):
        wanted = set()
        for song in (YOU_PLACED, PLACE + place) + (ENDING if place <= 3 else ()):
            wanted |= voices_of(songs, song)
        parts = {0x10: songs, 0x01: tones(bank, wanted)}
        assert set(parts) == set(places), 'not the parts sound_area_map_7 has'
        data = bytearray()
        for kind, part in sorted(parts.items(), key=lambda p: places[p[0]][0]):
            at, size = places[kind]
            assert len(part) <= size and at - BASE >= len(data), f'place {place}: area {kind:02X} has {size:X} bytes, not {len(part):X}'
            data += bytes(at - BASE - len(data)) + part
        name = f'DAYTONA/G{place:02d}.SND'
        with open(os.path.join(out, name), 'wb') as f:
            f.write(data)
        names.append(name)
        sizes.append(len(data))
    path = os.path.join(out, 'PATCHED.txt')
    have = open(path).read().split() if os.path.exists(path) else []
    with open(path, 'w') as f:
        f.write('\n'.join(sorted({*have, *names})) + '\n')
    print(f'the places\' voices: 40 files, {min(sizes)} to {max(sizes)} bytes, {sum(sizes)} in all')


if __name__ == '__main__':
    main()
