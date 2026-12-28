"""The course select's pictures of the songs' names, put after the cars' pictures in DAYTONA/PICS95.BIN
(docs/music.md, "On the course select").

usage: song_pictures.py <cce extracted dir> <out dir> [95|original]
  Rewrites <out dir>/DAYTONA/PICS95.BIN, as tools/car_pictures.py left it. The last word is the disc's
  version of The King of Speed, Let's Go Away and Sky High, as for tools/options_sound.py.

The names are the ones Options > Sound shows: CCE's own pictures, bare of "(remix)" where the page
shows them so, with an L and an R in the same lettering for the marks beside them. Their colours are
laid out as the course names' are (1-7 the letters, 8-15 the plate), so the course select's palettes
fit them.

The block follows the cars' end tag, which the word at PICS95.BIN +48 points at:
  'SONG', the address of a map (0, 1, 2 ...: every picture's characters are its cells in order), then
  by song 0-12, L and R: the characters' address, their bytes (a word), the width in cells (a word);
  the map, the characters. src/menu/select/draw_course_song.s draws from it.
It is the same size with either version of the songs, so every file on the disc lies at the same place.
"""
import os
import struct
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(__file__))
import sound_names  # noqa: E402
from car_art import PICS_AT, PICS_END, PICS_TAG  # noqa: E402
from options_sound import bgm_list  # noqa: E402

SONG_TAG = 0x534F4E47               # 'SONG'
SONGS, MARKS = 13, 'LR'
NAME_CELLS, MARK_CELLS = 31, 2      # the most the page has room for (draw_course_song.s)
BLOCK = 0x6800


def picture(opt, slct, kind, i):
    img = sound_names.picture(opt, slct, i)
    if kind == 'bare':
        img = img[:, :sound_names.bare_cut(img)]
    return sound_names.trim(img)


def mark(lettering, letter):
    """A letter's picture without the empty columns a name starts with."""
    img = lettering.name(letter)
    used = np.where(img.any(0))[0]
    img = img[:, used[0]:used[-1] + 1]
    return np.pad(img, ((0, 0), (0, -img.shape[1] % 8)))


def chars_of(img):
    """The picture's cells as 16-colour characters, row by row."""
    return b''.join((px[:, 0::2] << 4 | px[:, 1::2]).astype(np.uint8).tobytes()
                    for px in (img[r:r + 8, c:c + 8] for r in range(0, 24, 8) for c in range(0, img.shape[1], 8)))


def block(opt, slct, music, at):
    """The block for the disc's version of the songs, to be loaded at `at`."""
    names = [picture(opt, slct, *what) for what, _ in bgm_list(music)[:SONGS]]
    assert max(n.shape[1] for n in names) <= 8 * NAME_CELLS
    lettering = sound_names.Lettering(opt, slct)
    marks = [mark(lettering, m) for m in MARKS]
    assert max(m.shape[1] for m in marks) <= 8 * MARK_CELLS, [m.shape for m in marks]
    pictures = names + marks
    cells = struct.pack(f'>{3 * NAME_CELLS + 1}H', *range(3 * NAME_CELLS + 1))
    map_at = at + 8 + 8 * len(pictures)
    entries, chars, places = b'', b'', {}
    for img in pictures:
        data = chars_of(img)
        if data not in places:
            places[data] = map_at + len(cells) + len(chars)
            chars += data
        entries += struct.pack('>IHH', places[data], len(data), img.shape[1] // 8)
    out = struct.pack('>II', SONG_TAG, map_at) + entries + cells + chars
    assert len(out) <= BLOCK, f'the songs\' names take {len(out)} bytes'
    return out + bytes(BLOCK - len(out)), len(out)


def main():
    cce, dst = sys.argv[1], sys.argv[2]
    music = sys.argv[3] if len(sys.argv) > 3 else '95'
    opt = open(os.path.join(cce, 'DAYTONA', 'OPT.DAT'), 'rb').read()
    slct = open(os.path.join(cce, 'DAYTONA', 'SLCT.BIN'), 'rb').read()
    path = os.path.join(dst, 'DAYTONA', 'PICS95.BIN')
    pics = open(path, 'rb').read()
    end = struct.unpack_from('>I', pics, 48)[0] + 4
    pics = pics[:end - PICS_AT]
    assert struct.unpack_from('>I', pics, len(pics) - 4)[0] == PICS_TAG
    songs, used = block(opt, slct, music, end)
    assert end + len(songs) <= PICS_END, f'the pictures run to 0x{end + len(songs):X}'
    open(path, 'wb').write(pics + songs)
    print(f'song pictures: {SONGS} names ({music}), {used} bytes of {BLOCK}; PICS95.BIN {len(pics) + len(songs)} bytes')


if __name__ == '__main__':
    main()
