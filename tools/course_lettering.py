"""Words in the lettering of the select screens' course names (docs/music.md, "On the course select").

usage: course_lettering.py <cce extracted dir> <sheet.png> [text ...]
  Draws CCE's own names and then the texts, twice the size, to look at. tools/song_pictures.py makes
  the songs' names with it.

The course, car and link pages' words are pictures: white ink (palette 1-7, then 11, from white to nearly
black) on a black plate about three pixels wide, whose edge fades into the page's colour (15 down to 8).
Most letters are cut from those pictures (CUT), each its ink alone; the ones on the car and link pages are
a line or more taller, so they are pressed to the course names' 14 lines, as wide as they
were. K, R, Y, A, the apostrophe
and the brackets stand on none of them: they are drawn here (DRAWN) in the same strokes. The plate is
drawn from the distance to the ink; National Park Speedway put together again this way is in the sheet.
"""
import os
import struct
import sys

import numpy as np
from PIL import Image, ImageDraw

CAP, BASE = 14, 19                      # a capital's lines, and the line under them in our pictures
COURSE_CHARS, CAR_CHARS, LINK_CHARS = 0x280D0, 0x2CC12, 0x362DA     # each page's characters in its file
# word: (file, characters, map, width in cells, the line under its capitals, a capital's lines)
WORDS = {'sea': ('ARC', COURSE_CHARS, 0x2C87C, 35, 19, 14), 'dinosaur': ('ARC', COURSE_CHARS, 0x2C94E, 27, 19, 14),
         'three': ('ARC', COURSE_CHARS, 0x2C9F0, 36, 19, 14), 'national': ('ARC', COURSE_CHARS, 0x2CAC8, 37, 18, 14),
         'desert': ('ARC', COURSE_CHARS, 0x2CBA6, 18, 19, 14),
         'hornet': ('ARC', CAR_CHARS, 0x34BB8, 14, 19, 15), 'magic': ('ARC', CAR_CHARS, 0x34C0C, 14, 18, 15),
         'uma': ('ARC', CAR_CHARS, 0x34D08, 14, 19, 15), 'oriole': ('ARC', CAR_CHARS, 0x34C60, 14, 19, 15.5),
         'wolf': ('ARC', CAR_CHARS, 0x34DB0, 14, 19, 15), 'laps': ('LINK', LINK_CHARS, 0x35F9E, 9, 20, 17)}
# letter: (word, first pixel column, end)
CUT = {'S': ('three', 80, 94), 'G': ('sea', 195, 209), 'D': ('dinosaur', 8, 22), 'C': ('dinosaur', 120, 134),
       'T': ('three', 7, 20), 'N': ('national', 8, 21), 'P': ('national', 112, 125), 'H': ('hornet', 3, 19),
       'M': ('magic', 3, 24), 'U': ('uma', 3, 19), 'O': ('oriole', 3, 19), 'W': ('wolf', 3, 29), 'L': ('laps', 5, 16),
       'a': ('sea', 37, 50), 'd': ('sea', 83, 97), 'e': ('three', 46, 59), 'f': ('wolf', 54, 64),
       'g': ('magic', 42, 57), 'h': ('three', 21, 34), 'i': ('dinosaur', 24, 30), 'k': ('national', 151, 164),
       'l': ('sea', 226, 232), 'm': ('uma', 20, 44), 'n': ('dinosaur', 32, 45), 'o': ('dinosaur', 46, 60),
       'p': ('three', 173, 186), 'r': ('three', 36, 45), 's': ('dinosaur', 61, 74), 't': ('sea', 132, 141),
       'u': ('dinosaur', 89, 103), 'v': ('three', 110, 123), 'w': ('three', 231, 251), 'x': ('sea', 247, 260),
       'y': ('three', 265, 278)}
# letter: (its outline, then the holes in it), in pixels from the top left of a capital
DRAWN = {'K': [[(0, 0), (5.6, 0), (5.6, 5.4), (8.3, 0), (13.9, 0), (10.5, 6.3), (14.4, 14), (8.6, 14), (5.6, 7.9),
                (5.6, 14), (0, 14)]],
         'R': [[(0, 0), (9.2, 0), (11.6, .6), (13, 2), (13.4, 4), (13, 5.8), (11.4, 7), (12.9, 7.9), (13.4, 9.4),
                (13.4, 14), (8.2, 14), (8.2, 9.2), (7.7, 8.4), (5.6, 8.2), (5.6, 14), (0, 14)],
               [(5.6, 2.6), (7.6, 2.8), (8, 4.1), (7.6, 5.5), (5.6, 5.8)]],
         'Y': [[(0, 0), (5.5, 0), (7.3, 5.2), (9.1, 0), (14.6, 0), (10.1, 8.6), (10.1, 14), (4.5, 14), (4.5, 8.6)]],
         'A': [[(3.7, 0), (11.3, 0), (15, 14), (9.6, 14), (9.2, 11.4), (5.8, 11.4), (5.4, 14), (0, 14)],
               [(7.5, 3), (8.8, 9), (6.2, 9)]],
         "'": [[(0, 0), (5, 0), (4, 5.4), (1, 5.4)]],
         '(': [[(3.6, -.4), (6.8, -.4), (5.5, 3.4), (5.1, 7.6), (5.5, 11.8), (6.8, 15.6), (3.6, 15.6), (1, 12),
                (0, 7.6), (1, 3.2)]]}
DRAWN[')'] = [[(6.8 - x, y) for x, y in DRAWN['('][0]]]
GAP, SPACE = 1, 7                       # empty columns between letters, and between words
TUCK = 3                                # how far a slanted letter may reach over the one before it
PLATE = 3.0                             # how far the plate reaches from the ink
FINE = 8                                # the drawing's steps in a pixel
# palette entry: how light the ink is; how much of the plate covers the page
INK = {1: 1, 2: 26 / 31, 3: 23 / 31, 4: 19 / 31, 5: 14 / 31, 6: 10 / 31, 7: 7 / 31, 11: 4 / 31}
# an arrow's triangle in its 24x24 picture, pointing left: tip and base columns, top and bottom lines
ARROW = (2, 22, 2, 22)
ARROW_LETTERS = {'L': """###....
                         ###....
                         ###....
                         ###....
                         ###....
                         ###....
                         ###....
                         #######
                         #######""",
                 'R': """######.
                         #######
                         ###.###
                         ###.###
                         ######.
                         ######.
                         ###.###
                         ###.###
                         ###.###"""}
ARROW_LIGHT = (1, 17 / 31)              # its ink at the top and at the bottom
ARROW_PLATE = 2.0
# the music note: its columns, the top left of each head, the beam across the stems
NOTE_WIDTH = 18
NOTE_HEADS = ((0, 14.5), (10, 12.5))
NOTE_BEAM = ((5, 4.5), (17.5, 2), (17.5, 6), (5, 8.5))
NOTE_GAP = 7                            # empty columns between it and the name
EDGE = {0: 0, 9: .18, 10: .36, 12: .55, 13: .73, 14: .91, 15: 1}


def picture(data, chars, at, w):
    cells = np.array(struct.unpack_from(f'>{3 * w}H', data, at)).reshape(3, w)
    img = np.zeros((24, 8 * w), np.uint8)
    for r in range(3):
        for c in range(w):
            t = np.frombuffer(data, np.uint8, 32, chars + 32 * int(cells[r, c] & 0xFFF))
            img[8 * r:8 * r + 8, 8 * c:8 * c + 8] = np.stack([t >> 4, t & 15], 1).reshape(8, 8)
    return img


def resized(a, w, h):
    return np.clip(np.asarray(Image.fromarray(a.astype(np.float32)).resize((w, h), Image.BOX if w * h < a.size
                                                                           else Image.BILINEAR)), 0, 1)


def nearest(values, table):
    keys = list(table)
    return np.array(keys, np.uint8)[np.abs(values[..., None] - np.array(list(table.values()))).argmin(-1)]


def drawn(shapes):
    w = int(np.ceil(max(x for x, _ in shapes[0])))
    im = Image.new('L', (w * FINE, 24 * FINE))
    d = ImageDraw.Draw(im)
    for k, shape in enumerate(shapes):
        d.polygon([(x * FINE, (y + BASE - CAP) * FINE) for x, y in shape], fill=0 if k else 255)
    return resized(np.asarray(im) / 255, w, 24)


class Lettering:
    def __init__(self, cce):
        files = {f: open(os.path.join(cce, 'DAYTONA', f + '.DAT'), 'rb').read() for f in ('ARC', 'LINK')}
        light = np.array([INK.get(i, 0) for i in range(16)])
        self.words = {k: picture(files[f], chars, at, w) for k, (f, chars, at, w, _, _) in WORDS.items()}
        self.ink = {ch: drawn(shapes) for ch, shapes in DRAWN.items()}
        for ch, (word, a, b) in CUT.items():
            base, cap = WORDS[word][4:]
            self.ink[ch] = self.fitted(light[self.words[word][:, a:b]], base, cap)

    @staticmethod
    def fitted(ink, base, cap):
        """A letter's ink with its capitals CAP lines high, standing on line BASE."""
        if cap == CAP:
            return np.pad(ink, ((4, 4), (0, 0)))[4 + base - BASE:][:24]
        fine = np.repeat(np.repeat(ink, 16, 0), 16, 1)
        fine = np.pad(resized(fine, fine.shape[1], round(24 * 16 * CAP / cap)), ((0, 16 * 24), (0, 0)))
        top = round(16 * base * CAP / cap) - 16 * BASE
        fine = np.pad(fine, ((max(0, -top), 0), (0, 0)))[max(0, top):][:16 * 24]
        return resized(fine, ink.shape[1], 24)

    def line(self, text):
        """The text's ink."""
        out = np.zeros((24, 0))
        for k, word in enumerate(text.split(' ')):
            for j, ch in enumerate(word):
                piece = self.ink[ch]
                x = out.shape[1] + (GAP if j else SPACE if k else 0)
                if j:                   # as close as leaves GAP between the two at every line and the next
                    for back in range(TUCK):
                        a = np.pad(out, ((0, 0), (0, piece.shape[1] + GAP)))[:, x - back - 1 - GAP:][:, :piece.shape[1] + 2 * GAP]
                        b = np.pad(piece, ((0, 0), (0, 2 * GAP)))[:, :a.shape[1]] > .15
                        near = b | np.roll(b, 1, 0) | np.roll(b, -1, 0)
                        reach = near.copy()
                        for g in range(1, 2 * GAP + 1):
                            reach[:, g:] |= near[:, :-g]
                        if (reach & (a > .15)).any():
                            break
                        x -= 1
                new = np.zeros((24, max(out.shape[1], x + piece.shape[1])))
                new[:, :out.shape[1]] = out
                new[:, x:x + piece.shape[1]] = np.maximum(new[:, x:x + piece.shape[1]], piece)
                out = new
        return out

    @classmethod
    def arrow(cls, letter, left):
        """A shaded triangle pointing left or right with the letter cut out of it, 3 cells wide."""
        tip, base, top, bottom = ARROW
        im = Image.new('L', (24 * FINE, 24 * FINE))
        ImageDraw.Draw(im).polygon([(tip * FINE, (top + bottom) / 2 * FINE), (base * FINE, top * FINE),
                                    (base * FINE, bottom * FINE)], fill=255)
        ink = resized(np.asarray(im) / 255, 24, 24)
        shape = ink if left else ink[:, ::-1]
        cut = np.array([[ch == '#' for ch in row.strip()] for row in ARROW_LETTERS[letter].split('\n')])
        h, w = cut.shape
        x = base - 2 - w if left else 24 - base + 2
        y = (top + bottom - h) // 2
        ink = shape * np.linspace(*ARROW_LIGHT, 24)[:, None]
        ink[y:y + h, x:x + w][cut] = 0
        return cls.plated(ink, 0, ARROW_PLATE, shape)

    @staticmethod
    def note():
        """Two notes joined by a beam, shaded as the arrows are: the ink, and the shape it fills."""
        im = Image.new('L', (NOTE_WIDTH * FINE, 24 * FINE))
        d = ImageDraw.Draw(im)
        for x, y in NOTE_HEADS:
            d.ellipse([x * FINE, y * FINE, (x + 7.5) * FINE, (y + 5.5) * FINE], fill=255)
            d.rectangle([(x + 5) * FINE, (y - 9.5) * FINE, (x + 7.5) * FINE, (y + 3) * FINE], fill=255)
        d.polygon([(x * FINE, y * FINE) for x, y in NOTE_BEAM], fill=255)
        shape = resized(np.asarray(im) / 255, NOTE_WIDTH, 24)
        return shape * np.linspace(*ARROW_LIGHT, 24)[:, None], shape

    @staticmethod
    def plated(ink, sides=4, plate=PLATE, shape=None):
        """The ink on its plate, as palette entries, `sides` columns either side; the plate goes round
        `shape` where the ink itself is shaded or has something cut out of it."""
        ink = np.pad(ink, ((0, 0), (sides, sides)))
        shape = ink if shape is None else np.pad(shape, ((0, 0), (sides, sides)))
        h, w = ink.shape
        s = 4
        fine = np.pad(resized(shape, w * s, h * s) > .5, s * 4)
        cover = np.zeros((h * s, w * s))
        for dy in range(-4 * s, 4 * s + 1):
            for dx in range(-4 * s, 4 * s + 1):
                a = plate + .5 - np.hypot(dx, dy) / s
                if a > 0:
                    part = fine[4 * s + dy:][:h * s, 4 * s + dx:4 * s + dx + w * s]
                    np.maximum(cover, part * min(1, a), out=cover)
        cover = cover.reshape(h, s, w, s).mean((1, 3))
        return np.where(ink > 2 / 31, nearest(ink, INK), nearest(cover, EDGE)).astype(np.uint8)

    def name(self, text, most=None, note=False):
        """The text's picture, padded to whole cells, with the music note before it if asked; the text is
        narrowed for the whole to be at most `most` cells wide."""
        ink = self.line(text)
        room = 8 * most - 8 - (NOTE_WIDTH + NOTE_GAP if note else 0) if most else ink.shape[1]
        if ink.shape[1] > room:
            fine = np.repeat(np.repeat(ink, 4, 0), 16, 1)
            ink = resized(fine, room, 24)
        shape = ink
        if note:
            ink, shape = (np.hstack([part, np.zeros((24, NOTE_GAP)), ink]) for part in self.note())
        img = self.plated(ink, shape=shape)
        return np.pad(img, ((0, 0), (0, -img.shape[1] % 8)))


def main():
    lettering = Lettering(sys.argv[1])
    texts = sys.argv[3:]
    imgs = [lettering.words['national'], np.roll(lettering.name('National Park Speedway'), -1, 0),
            lettering.words['three'], lettering.name('Three Seven Speedway')]
    imgs += [lettering.arrow('L', True), lettering.arrow('R', False)]
    for t in texts:
        imgs.append(lettering.name(t))
        print(f'{imgs[-1].shape[1] // 8:3} cells  {t}')
    light = {**{k: (v * 255,) * 3 for k, v in INK.items()}, **{k: (0, 110 * (1 - v), 105 * (1 - v)) for k, v in EDGE.items()},
             8: (0, 110, 105)}
    colours = np.array([light[i] for i in range(16)]).astype(np.uint8)
    sheet = np.zeros((24 * len(imgs), max(i.shape[1] for i in imgs)), np.uint8)
    for k, img in enumerate(imgs):
        sheet[24 * k:24 * k + 24, :img.shape[1]] = img
    Image.fromarray(colours[sheet]).resize((sheet.shape[1] * 3, sheet.shape[0] * 3), 0).save(sys.argv[2])


if __name__ == '__main__':
    main()
