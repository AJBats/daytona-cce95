"""Options > ULTIMATE SETTINGS, appended to DAYTONA/OPT.DAT after tools/options_keys.py's block: the
page's rows, their words and the page's heading. src/menu/options/ultimate_page.s runs it.

usage: options_ultimate.py <cce extracted dir> <out dir> [--sheet <png>]
  Rewrites <out dir>/DAYTONA/OPT.DAT (options_keys.py's), with this page's block at ULTIMATE_AT.
  --sheet also saves the words and the heading.

To add a setting: a line in ROWS below, with a byte of the shared block (src/shared.s) that is 0
without a save. The bytes from 002FD740 to 002FD77F go with the save as they are (docs/backup.md), so
a new one there needs nothing else. The page counts, places, lights and steps the rows from the block.

The Options screens' text is boxes of cells, 3 rows high, of 4-bit 8x8 characters, dark letters on a
light plate. The page keeps the main Options page's characters in VRAM (0xA000 on), and the block's own
go right behind them, copied when Options opens and when the Sound page, which overwrites them, is
left. The words are put together from letters cut out of the main page's words, with the plate made anew round them. The heading's letters
are the KEY CONFIG and SOUND headings' own U, I and E, and an L, T, M and A drawn here in their shapes.

The block (big-endian; all addresses are where OPT.DAT is loaded, at 0x250000):
  +00  l  the characters behind the main page's       +04  l  their bytes
  +08  l  the heading's characters                    +0C  l  their bytes
  +10  l  the heading's cells, 5 rows                 +14  w  its width in cells   +16  w  its column
  +18  l  the rows, ROW bytes each                    +1C  w  how many, with EXIT, the last
  +20     the cells of ULTIMATE SETTINGS, the main page's row, 3 x LINK_W
A row: l the label's cells, b its width, b its line, b how many values (EXIT: 0), b 0, l the setting's
byte, l the byte that is 1 for the last value (0: the row has none), l its values.
A value: l its cells, b its column, b its width, w 0.
"""
import os
import re
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OPT_AT = 0x250000
ULTIMATE_AT = 0x2B3000              # src/menu/memory.s: OPT_ULTIMATE
LINK_AT, LINK_W = ULTIMATE_AT + 0x20, 23    # DAT_0603F5E8.s has the row's place and width
MAIN_CHARS, MAIN_SIZE = 0x14B04, 0x1C164    # in the file: the main page's characters, their bytes
FIRST_CELL = 0x7660 // 32           # the first character behind them
LAST_CELL = 0xB00                   # VRAM 0x20000, where the background's begin
KEY_CONFIG = (0x470F8, 0x49104, 26)     # the headings: characters, cells, width
SOUND = (0x49208, 0x49ACC, 15)

# label, the setting's name in src/shared.s, its values from 0 on, the byte that is 1 for the last value
ROWS = [
    ('ATTRACT MODE', 'SHARED_ATTRACT', ['ORIGINAL', 'CCE', 'RANDOM'], 'SHARED_ATTRACT_RANDOM'),
    ('SPEED', 'SHARED_SPEED_UNIT', ['KPH', 'MPH'], None),
    ('COACH', 'SHARED_COACH', ['ORIGINAL', 'CCE'], None),
    ('DRONES', 'SHARED_DRONES', ['ORIGINAL', 'CCE'], None),
]
FIRST_LINE, LINE_STEP = 13, 4       # the rows' lines, in cells
COLON_X, VALUE_X, VALUE_GAP = 17, 20, 1     # columns from the page's own, 20

# the main page's words letters are cut from: their cells in the file, width in cells
WORDS = {'ARCADE': (0x1C1C8, 9), 'TIME ATTACK': (0x1C75C, 15), 'GAME MODE': (0x1C354, 18),
         'HANDLING': (0x1C46E, 12), 'SOUND': (0x1C72C, 8), 'EXIT': (0x1C31E, 6), 'KEY CONFIG': (0x1C4E0, 14),
         'GHOST TYPE': (0x1C3C0, 18), 'TIME COMPARE': (0x1C7B6, 18)}
# letter: (word, first pixel column, end)
LETTERS = {'A': ('ARCADE', 2, 13), 'R': ('ARCADE', 13, 23), 'C': ('ARCADE', 23, 34), 'D': ('ARCADE', 45, 55),
           'E': ('ARCADE', 55, 65), 'T': ('TIME ATTACK', 2, 13), 'X': ('EXIT', 13, 24), 'I': ('EXIT', 24, 33), 'O': ('SOUND', 12, 24),
           'G': ('GAME MODE', 2, 13), 'N': ('HANDLING', 23, 34), 'L': ('HANDLING', 44, 55),
           'S': ('SOUND', 2, 13), 'U': ('SOUND', 24, 35), 'K': ('KEY CONFIG', 2, 13),
           'H': ('HANDLING', 2, 13), 'M': ('GAME MODE', 53, 65), 'P': ('GHOST TYPE', 86, 97)}
# letter: the column of its cut with a bit of the letter beside it
STRAY = {'C': 0, 'S': 0, 'U': 10}
PLATE = 15
EDGE_PIXEL = 9
SPACE = 7                           # columns between two words
COLON = ('GAME MODE', 128, 144)


def picture(opt, chars, at, w, h=3):
    cells = np.array(struct.unpack_from(f'>{h * w}H', opt, at)).reshape(h, w)
    img = np.zeros((8 * h, 8 * w), np.uint8)
    for r in range(h):
        for c in range(w):
            t = np.frombuffer(opt, np.uint8, 32, chars + 32 * int(cells[r, c]))
            img[8 * r:8 * r + 8, 8 * c:8 * c + 8] = np.stack([t >> 4, t & 15], 1).reshape(8, 8)
    return img


def cut(opt, w, a, b):
    return picture(opt, MAIN_CHARS, *WORDS[w])[:, a:b].copy()


def pad8(img):
    return np.pad(img, ((0, 0), (0, -img.shape[1] % 8)))


def outline(img):
    """The plate anew, for letters that stood beside others in CCE's words: PLATE as far as 2 pixels round
    the ink, then CCE's soft edge, then nothing. Of what is cut out only the ink and its softened rim stay."""
    ink = np.pad((img > 0) & (img < 8), 3)
    near = lambda reach: np.logical_or.reduce([np.roll(ink, (y, x), (0, 1)) for y in range(-3, 4) for x in range(-3, 4)
                                               if y * y + x * x <= reach])[3:-3, 3:-3]
    out = np.where(near(9), EDGE_PIXEL, 0)
    out = np.where(near(5), PLATE, out)
    return np.where(near(2) & (img > 0), img, out).astype(np.uint8)


def letter(opt, ch):
    img = cut(opt, *LETTERS[ch])
    if ch in STRAY:
        img[:, STRAY[ch]] = 0
    return img


def word(opt, text):
    gap = np.zeros((24, SPACE), np.uint8)
    parts = [np.zeros((24, 3), np.uint8)]
    parts += [gap if ch == ' ' else letter(opt, ch) for ch in text]
    return pad8(outline(np.concatenate(parts + [np.zeros((24, 3), np.uint8)], 1)))


# The heading. A letter is its coverage, 0 to 1, LETTER_H lines from HEAD_TOP, on CCE's plate.
HEAD_TOP, LETTER_H, SS = 10, 21, 8
HEAD_X, LETTER_GAP, PLATE_L, PLATE_R = 57, 1.6, 7, 14
EDGE = {**{v: 1.0 for v in range(1, 6)}, 10: .6, 11: .5, 12: .4, 13: .25, 14: .1}     # CCE's softened edges
TONES = 1, 5                        # the letters' colours, first to last
# polygons in pixels, the letter's top left at 0, 0; the strokes measured on CCE's E, N, I and U
DRAWN = {
    'L': (17.5, [[(0, 0), (10.5, 0), (10.5, 3.6), (0, 3.6)], [(3, 0), (7.6, 0), (7.6, 21), (3, 21)],
                 [(0, 17.4), (17.5, 17.4), (17.5, 21), (0, 21)], [(13.6, 11.5), (17.5, 11.5), (17.5, 21), (13.6, 21)]]),
    'T': (18.5, [[(0, 0), (18.5, 0), (18.5, 3.6), (0, 3.6)], [(0, 0), (3.8, 0), (3.8, 8), (0, 8)],
                 [(14.7, 0), (18.5, 0), (18.5, 8), (14.7, 8)], [(6.9, 0), (11.6, 0), (11.6, 21), (6.9, 21)],
                 [(3.4, 17.4), (15.1, 17.4), (15.1, 21), (3.4, 21)]]),
    'M': (21.5, [[(0, 0), (6.6, 0), (6.6, 3.6), (0, 3.6)], [(14.9, 0), (21.5, 0), (21.5, 3.6), (14.9, 3.6)],
                 [(2.1, 0), (6.2, 0), (6.2, 21), (2.1, 21)], [(15.3, 0), (19.4, 0), (19.4, 21), (15.3, 21)],
                 [(2.1, 0), (6.9, 0), (12.6, 13.4), (8.9, 13.4)], [(14.6, 0), (19.4, 0), (12.6, 13.4), (8.9, 13.4)],
                 [(0, 17.4), (8.4, 17.4), (8.4, 21), (0, 21)], [(13.1, 17.4), (21.5, 17.4), (21.5, 21), (13.1, 21)]]),
    'A': (21, [[(3.6, 0), (12.9, 0), (12.9, 3.6), (3.6, 3.6)], [(8.2, 0), (12.6, 0), (6.6, 21), (2.2, 21)],
               [(8.4, 0), (12.8, 0), (18.8, 21), (14.4, 21)], [(5.4, 11.8), (15.6, 11.8), (15.6, 15.2), (5.4, 15.2)],
               [(0, 17.4), (8.3, 17.4), (8.3, 21), (0, 21)], [(12.7, 17.4), (21, 17.4), (21, 21), (12.7, 21)]]),
}


def inside(poly, x, y):
    odd = np.zeros(x.shape, bool)
    for (ax, ay), (bx, by) in zip(poly, poly[1:] + poly[:1]):
        if ay != by:
            odd ^= ((ay > y) != (by > y)) & (x < (bx - ax) * (y - ay) / (by - ay) + ax)
    return odd


def drawn(ch):
    w, polys = DRAWN[ch]
    cols = int(np.ceil(w))
    y, x = np.mgrid[0:LETTER_H * SS, 0:cols * SS] / SS + .5 / SS
    ink = np.logical_or.reduce([inside(p, x, y) for p in polys])
    return ink.reshape(LETTER_H, SS, cols, SS).mean((1, 3))


def heading_letters(opt):
    """U, I and E as CCE's headings have them, the others drawn."""
    out = {ch: drawn(ch) for ch in DRAWN}
    for ch, head, a, b in (('U', SOUND, 47, 68), ('I', KEY_CONFIG, 158, 175), ('E', KEY_CONFIG, 26, 46)):
        img = picture(opt, *head, 5)[HEAD_TOP:HEAD_TOP + LETTER_H, a:b]
        cover = np.vectorize(lambda v: EDGE.get(int(v), 0.0))(img)
        cols = np.flatnonzero((cover > .3).any(0))
        out[ch] = cover[:, cols[0]:cols[-1] + 1]
    return out


def heading(opt, text='ULTIMATE'):
    letters = heading_letters(opt)
    sound = picture(opt, *SOUND, 5)
    spans, x = [], PLATE_L
    for ch in text:
        spans.append((ch, round(x)))
        x += letters[ch].shape[1] + LETTER_GAP
    end = round(x - LETTER_GAP)
    width = (end + PLATE_R + 7) // 8 * 8
    # CCE's plate and shadow: SOUND's left end, a column between two of its letters, its right end
    middle = sound[:, 88:89].copy()
    left, right = sound[:, :PLATE_L].copy(), sound[:, 120 - (width - end):].copy()
    img = np.concatenate([left, np.repeat(middle, end - PLATE_L, 1), right], 1)
    body = img[HEAD_TOP:HEAD_TOP + LETTER_H]
    body[:, PLATE_L:end] = PLATE
    ends = np.r_[0:PLATE_L, end:width - 8]
    body[:, ends] = np.where(np.isin(body[:, ends], (1, 2, 3, 4, 5, 10, 12)), PLATE, body[:, ends])    # SOUND's S and D
    for ch, at in spans:
        for (r, c), cover in np.ndenumerate(letters[ch]):
            X, Y = at + c, r
            tone = TONES[0] + (TONES[1] - TONES[0]) * (X - PLATE_L) / (end - PLATE_L)
            tone = int(tone + (.25 if (X + Y) % 2 else .75))
            v = tone if cover > .75 else 10 if cover > .5 else 12 if cover > .3 else 14 if cover > .12 else None
            if v is not None:
                body[Y, X] = v
    return img


class Chars:
    """Characters behind the ones in place: 32 bytes -> its cell."""

    def __init__(self, first, have=b''):
        self.first, self.new = first, []
        self.cell = {}
        for c in range(len(have) // 32):
            self.cell.setdefault(have[32 * c:32 * c + 32], c)

    def cells(self, img, width=None):
        h, w = img.shape[0] // 8, img.shape[1] // 8
        out = np.zeros((h, width or w), '>u2')
        for r in range(h):
            for c in range(w):
                px = img[8 * r:8 * r + 8, 8 * c:8 * c + 8]
                t = (px[:, 0::2] << 4 | px[:, 1::2]).astype(np.uint8).tobytes()
                if t not in self.cell:
                    self.cell[t] = self.first + len(self.new)
                    self.new.append(t)
                out[r, c] = self.cell[t]
        return out


def shared(name):
    """A setting's address by its name in src/shared.s."""
    if name is None:
        return 0
    text = open(os.path.join(ROOT, 'src', 'shared.s')).read()
    base = int(re.search(r'\.set SHARED, (0x\w+)', text)[1], 16)
    found = re.search(rf'\.set {name}, SHARED \+ (0x\w+)', text)
    if not found:
        sys.exit(f'options_ultimate: src/shared.s has no {name}')
    return base + int(found[1], 16)


def build(opt, cce):
    """opt: the file so far; cce: CCE's, which the letters are cut from."""
    size = struct.unpack_from('>I', cce, MAIN_SIZE)[0]
    assert size == 32 * FIRST_CELL, hex(size)
    chars = Chars(FIRST_CELL, cce[MAIN_CHARS:MAIN_CHARS + size])
    head_chars = Chars(1, bytes(32))        # the first stays empty: it is what a cleared layer shows
    blob, at = bytearray(0x20), {}

    def put(data):
        blob.extend(bytes(-len(blob) % 4))
        blob.extend(data)
        return ULTIMATE_AT + len(blob) - len(data)

    def cells_of(text):
        if text not in at:
            cells = chars.cells(word(cce, text))
            at[text] = put(cells.tobytes()), cells.shape[1]
        return at[text]

    link = chars.cells(word(cce, 'ULTIMATE SETTINGS'))
    assert link.shape[1] == LINK_W, f'ULTIMATE SETTINGS is {link.shape[1]} cells wide: LINK_W, and DAT_0603F5E8.s'
    assert put(link.tobytes()) == LINK_AT
    rows, line = [], FIRST_LINE
    for text, setting, values, last in ROWS:
        label = np.zeros((24, 8 * (COLON_X + 2)), np.uint8)
        img = word(cce, text)
        assert img.shape[1] <= 8 * COLON_X, f'{text} runs into the colon'
        label[:, :img.shape[1]] = img
        label[:, 8 * COLON_X:] = cut(cce, *COLON)
        cells = chars.cells(label)
        boxes, x = b'', VALUE_X
        for v in values:
            a, w = cells_of(v)
            boxes += struct.pack('>IBBH', a, x, w, 0)
            x += w + VALUE_GAP
        assert x - VALUE_GAP <= 66, f'{text}: its values run past the screen'
        rows.append(struct.pack('>IBBBxIII', put(cells.tobytes()), cells.shape[1], line, len(values), shared(setting),
                                shared(last), put(boxes)))
        line += LINE_STEP
    a, w = cells_of('EXIT')
    rows.append(struct.pack('>IBBBxIII', a, w, line, 0, 0, 0, 0))
    assert line + 3 <= 54, 'too many rows for the screen: LINE_STEP'
    rows_at = put(b''.join(rows))
    head = heading(cce)
    head_cells = head_chars.cells(head)
    head_at = put(head_cells.tobytes())
    new_at, head_chars_at = put(b''.join(chars.new)), put(bytes(32) + b''.join(head_chars.new))
    assert FIRST_CELL + len(chars.new) <= LAST_CELL
    struct.pack_into('>IIIIIHHIH', blob, 0, new_at, 32 * len(chars.new), head_chars_at, 32 * (1 + len(head_chars.new)),
                     head_at, head_cells.shape[1], HEAD_X, rows_at, len(rows))
    end = OPT_AT + len(opt)
    assert end <= ULTIMATE_AT, f'options_ultimate: OPT.DAT already runs to {end:08X}, past ULTIMATE_AT'
    return bytes(opt) + bytes(ULTIMATE_AT - end) + bytes(blob), len(chars.new), len(head_chars.new), len(blob)


def sheet(cce, path):
    from PIL import Image
    images = [word(cce, 'ULTIMATE SETTINGS')]
    for text, _, values, _ in ROWS:
        images += [word(cce, t) for t in [text] + values]
    images.append(heading(cce))
    w = max(i.shape[1] for i in images)
    out = np.concatenate([np.pad(i, ((0, 4), (0, w - i.shape[1]))) for i in images])
    Image.fromarray(out * 17).resize((3 * w, 3 * out.shape[0]), 0).save(path)


def main():
    args = sys.argv[1:]
    cce = open(os.path.join(args[0], 'DAYTONA', 'OPT.DAT'), 'rb').read()
    if '--sheet' in args:
        sheet(cce, args[args.index('--sheet') + 1])
    path = os.path.join(args[1], 'DAYTONA', 'OPT.DAT')
    out, new, head, size = build(open(path, 'rb').read(), cce)
    open(path, 'wb').write(out)
    print(f'options: ULTIMATE SETTINGS, {len(ROWS)} rows; {new} + {head} new chars; {size} bytes at {ULTIMATE_AT:08X}; '
          f'OPT.DAT {len(out)} bytes')


if __name__ == '__main__':
    main()
