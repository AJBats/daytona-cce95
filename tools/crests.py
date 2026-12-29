"""The second pass on the '95 liveries (docs/liveries.md): each car a team with a crest, drawn pixel by pixel
at the game's own texture sizes, the way DUSA's Hornet is.

What the Hornet's paint does, and every car here follows:
- two loud colours split by panel, the sides one and the top another, over grey sills;
- a crest on the hood: a mascot in black and gold, SINCE and the year either side, the name in wide
  square letters lit in a sweep from the left, bars at its ends, a motto under it;
- a square number with a dark left edge in a black outline;
- a sponsor of another trade in big script on the trunk, with a banner;
- hard pixels: black outlines, dithered airbrushing, nothing anti-aliased.

Art is drawn as maps of roles (small integers), so the automatic and the manual livery share the pixels and
differ in what colour each role is.
"""
import os
import sys

import cv2
import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(__file__))
import liveries as lv  # noqa: E402

BLACK, G0, G1, G2, G3, G4, N0, N1, N2, N3, N4, A0, A1, A2, A3, X = range(16)
# G: the ground, light to dark; N: the name's ramp, light to dark; A: the mascot's and motto's; X: an extra
GROUND, NAME, GOLD = (G0, G1, G2, G3, G4), (N0, N1, N2, N3, N4), (A0, A1, A2, A3)


# ---------------------------------------------------------------- shapes

def poly(shape, *polys):
    """A mask of polygons in texel coordinates, a texel in where its middle is."""
    k = 8
    img = Image.new('1', (shape[1] * k, shape[0] * k))
    d = ImageDraw.Draw(img)
    for p in polys:
        d.polygon([(x * k, y * k) for x, y in p], fill=1)
    return np.array(img)[k // 2::k, k // 2::k]


def disc(shape, cx, cy, r):
    y, x = np.mgrid[:shape[0], :shape[1]] + 0.5
    return np.hypot(x - cx, y - cy) <= r


def grown(m, n=1):
    """m and the texels within n of it, corners left out."""
    for _ in range(n):
        p = np.pad(m, 1)
        m = m | p[:-2, 1:-1] | p[2:, 1:-1] | p[1:-1, :-2] | p[1:-1, 2:]
    return m


def grown8(m):
    return cv2.dilate(m.astype(np.uint8), np.ones((3, 3), np.uint8)) > 0


def letter(ch, w, h, sv, sh):
    """A wide square capital, w x h texels, its uprights sv and its bars sh wide."""
    m = np.zeros((h, w), bool)
    thin = 2 if h > 8 else 1                # the middle bar, high enough to leave the counter above it open
    mid = (h - sh) // 2 if ch == 'H' else min(sh + (3 if sh < 3 else 2), h - thin - 1)
    thin = sh if ch == 'H' else thin
    left, right = np.s_[:, :sv], np.s_[:, w - sv:]
    top, bottom, bar = np.s_[:sh], np.s_[h - sh:], np.s_[mid:mid + thin]
    cut = []
    if ch in 'HMNUWOADBPRELFCGKQ':
        m[left] = 1
    if ch in 'HMNUWOAQ':
        m[right] = 1
    if ch in 'OADBPREFCGTSZQI':
        m[top] = 1
    if ch in 'OUDBELCGSZQI':
        m[bottom] = 1
    if ch in 'HABPREFS':
        m[bar] = 1
    if ch in 'OUDBCGQS':
        cut += [(h - 1, 0)]
    if ch in 'OACGSQ':
        cut += [(0, 0)]
    if ch in 'OADBPRSQ':
        cut += [(0, w - 1)]
    if ch in 'OUDBGSQ':
        cut += [(h - 1, w - 1)]
    if ch in 'I':
        m[:] = 0
        m[:, (w - sv) // 2:(w - sv) // 2 + sv] = 1
    if ch == 'T':
        m[:, (w - sv) // 2:(w - sv) // 2 + sv] = 1
    if ch == 'D':
        m[right] = 1
    if ch in 'BPR':
        m[:mid + thin, w - sv:] = 1
        if ch == 'B':
            m[mid:, w - sv:] = 1
            m[mid, w - 1] = 0
    if ch == 'R':
        m |= poly((h, w), [(w - 2 * sv, mid + thin - 1), (w - sv, mid + thin - 1), (w, h), (w - sv - 0.5, h)])
    if ch == 'G':
        m[mid:, w - sv:] = 1
        m[mid:mid + thin, w // 2:] = 1
        m[sh:mid, w - sv:] = 0
        if h <= 8:                          # one row for the bar and one for the foot, or the letter fills in
            m[sh:h - 1, sv:w - sv] = 0
            m[sh + 1, w // 2:] = 1
            m[sh, w - sv:] = 0
    if ch == 'S':
        m[:mid + thin, :sv] = 1
        m[mid:, w - sv:] = 1
    if ch == 'W':
        c0 = (w - sv) // 2
        m[h // 3:, c0:c0 + sv] = 1
        m[bottom] = 1
        cut += [(h - 1, 0), (h - 1, w - 1)]
    if ch == 'M':
        c0 = (w - sv) // 2
        m[:h - h // 3, c0:c0 + sv] = 1
        m[top] = 1
        cut += [(0, 0), (0, w - 1)]
    if ch == 'N':
        m |= poly((h, w), [(0, 0), (sv + 0.5, 0), (w, h), (w - sv - 0.5, h)])
    if ch == 'X':
        s = sv * 1.25
        m |= poly((h, w), [(0, 0), (s, 0), (w, h), (w - s, h)], [(w - s, 0), (w, 0), (s, h), (0, h)])
    for y, x in cut:
        m[y, x] = 0
    return m


def word(text, widths, h, sv, sh, gap=1):
    """Letters side by side; widths one number or one a letter."""
    if isinstance(widths, int):
        widths = [widths] * len(text)
    parts = []
    for ch, w in zip(text, widths):
        parts += [letter(ch, w, h, sv, sh), np.zeros((h, gap), bool)]
    return np.concatenate(parts[:-1], 1)


def slanted(m, step=3):
    """m leaning to the right, a texel every step rows."""
    h, w = m.shape
    lean = (h - 1) // step
    out = np.zeros((h, w + lean), bool)
    for y in range(h):
        s = (h - 1 - y) // step
        out[y, s:s + w] = m[y]
    return out


SMALL = {k: v.split() for k, v in {
    'A': '.##. #..# #### #..# #..#', 'B': '###. #..# ###. #..# ###.', 'C': '.### #... #... #... .###',
    'D': '###. #..# #..# #..# ###.', 'E': '#### #... ###. #... ####', 'F': '#### #... ###. #... #...',
    'G': '.### #... #.## #..# .###', 'H': '#..# #..# #### #..# #..#', 'I': '# # # # #', 'J': '..## ...# ...# #..# .##.',
    'K': '#..# #.#. ##.. #.#. #..#', 'L': '#... #... #... #... ####', 'M': '#...# ##.## #.#.# #...# #...#',
    'N': '#..# ##.# #.## #..# #..#', 'O': '.##. #..# #..# #..# .##.', 'P': '###. #..# ###. #... #...',
    'R': '###. #..# ###. #.#. #..#', 'S': '.### #... .##. ...# ###.', 'T': '### .#. .#. .#. .#.',
    'U': '#..# #..# #..# #..# .##.', 'V': '#..# #..# #..# .##. .##.', 'W': '#...# #...# #.#.# ##.## #...#',
    'X': '#..# #..# .##. #..# #..#', 'Y': '#.# #.# .#. .#. .#.', '1': '##. .#. .#. .#. ###', '4': '#..# #..# #### ...# ...#',
    '5': '#### #... ###. ...# ###.', '9': '.### #..# .### ...# .##.', '-': '... ... ### ... ...', ' ': '.. .. .. .. ..',
    "'": '# # . . .', '!': '# # # . #'}.items()}


def small(text, gap=1):
    parts = []
    for ch in text:
        g = np.array([[c == '#' for c in row] for row in SMALL[ch]])
        parts += [g, np.zeros((5, gap), bool)]
    return np.concatenate(parts[:-1], 1)


def script(text, font, size, first=None, width=None):
    """text in a Windows font without smoothing, its first letter at size first, from the same baseline."""
    first = first or size
    img = Image.new('1', (400, 140))
    d = ImageDraw.Draw(img)
    d.fontmode = '1'
    big, rest = (ImageFont.truetype(os.path.join(lv.FONTS, font), s) for s in (first, size))
    d.text((40, 90), text[0], fill=1, font=big, anchor='ls')
    x = 40 + d.textlength(text[0], font=big) - (first - size) * 0.12
    d.text((x, 90), text[1:], fill=1, font=rest, anchor='ls')
    m = np.array(img)
    ys, xs = np.where(m)
    m = m[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    if width and m.shape[1] != width:
        m = cv2.resize(m.astype(np.uint8), (width, m.shape[0]), interpolation=cv2.INTER_NEAREST) > 0
    return m


# ---------------------------------------------------------------- painting in roles

def put(cv, m, x, y, role):
    """Mask m at (x, y) in one role, or in the roles of a map its size."""
    h, w = m.shape
    y0, x0, y1, x1 = max(0, y), max(0, x), min(cv.shape[0], y + h), min(cv.shape[1], x + w)
    if y1 <= y0 or x1 <= x0:
        return
    part = np.s_[y0 - y:y1 - y, x0 - x:x1 - x]
    win = cv[y0:y1, x0:x1]
    win[m[part]] = role if np.isscalar(role) else role[part][m[part]]


def outlined(cv, m, x, y, role, grow=grown8, outline=BLACK):
    put(cv, grow(np.pad(m, 1)), x - 1, y - 1, outline)
    put(cv, m, x, y, role)


def stepped(t, roles):
    """t (0-1) in roles, checkered between steps as DUSA's airbrushing is."""
    y, x = np.indices(t.shape)
    v = np.clip(t, 0, 0.9999) * (len(roles) - 1)
    lo = np.floor(v).astype(int)
    f = v - lo
    up = (f > 0.7) | ((f > 0.35) & ((x + y) % 2 == 0))
    return np.array(roles)[np.clip(lo + up, 0, len(roles) - 1)]


def sweep(shape, roles, peak=0.3, lean=0.6):
    """The Hornet's lettering light: brightest at peak of the width, darker to the right and downward."""
    h, w = shape
    y, x = np.mgrid[:h, :w]
    u = (x + lean * y) / w
    return stepped(np.where(u < peak, (peak - u) * 1.1, (u - peak) / (1.02 - peak)), roles)


def bands(shape, roles):
    """Metal: light at the top to dark at the bottom, in checkered steps."""
    return stepped(np.mgrid[:shape[0], :shape[1]][0] / max(1, shape[0] - 1), roles)


def ground(w, h, cx, cy, r, edges=True):
    """A panel airbrushed darker behind its crest, its edges and nose rolled off."""
    y, x = np.mgrid[:h, :w] + 0.5
    cv = stepped(np.clip(1 - np.hypot(x - cx, y - cy) / r, 0, 1) * 0.98, (G0, G1, G2, G3))
    if edges:
        for k, g in ((4, G1), (2, G2)):
            cv[:, :k] = np.where(np.isin(cv[:, :k], (G0, G1)), g, cv[:, :k])
            cv[:, w - k:] = np.where(np.isin(cv[:, w - k:], (G0, G1)), g, cv[:, w - k:])
    return cv


# ---------------------------------------------------------------- numbers

def digit(ch, w, h, s):
    """A DUSA number's figure: square, its corners cut, its stroke s wide."""
    c = s * 0.62
    t = h / 2

    def ring(y0, y1):
        outer = [(c, y0), (w - c, y0), (w, y0 + c), (w, y1 - c), (w - c, y1), (c, y1), (0, y1 - c), (0, y0 + c)]
        k = c * 0.35
        inner = [(s + k, y0 + s), (w - s - k, y0 + s), (w - s, y0 + s + k), (w - s, y1 - s - k), (w - s - k, y1 - s),
                 (s + k, y1 - s), (s, y1 - s - k), (s, y0 + s + k)]
        return poly((h, w), outer) & ~poly((h, w), inner)
    half = s / 2
    if ch in '0':
        return ring(0, h)
    if ch == '1':
        return poly((h, w), [(w - s, 0), (w, 0), (w, h), (w - s, h), (w - s, s * 1.5), (0, s * 1.5), (0, s * 0.8)])
    if ch == '7':
        return poly((h, w), [(0, 0), (w, 0), (w, s * 1.35), (w * 0.62, h), (w * 0.62 - s * 1.12, h), (w - s * 1.1, s), (0, s)],
                    [(0, 0), (s * 0.7, 0), (s * 0.7, s * 1.5), (0, s * 1.5)])
    if ch == '2':                                   # a straight slant and a flat foot, open on both sides
        foot = h - s
        return poly((h, w), [(c, 0), (w - c, 0), (w, c), (w, h * 0.42), (s * 1.25, foot), (w, foot), (w, h), (0, h),
                             (0, foot - s * 0.35), (w - s, h * 0.36), (w - s, s), (s, s), (s, s * 1.75), (0, s * 1.75),
                             (0, c)])
    if ch in '3689':
        m = ring(0, t + half) | ring(t - half, h)
        gap = np.zeros((h, w), bool)
        hook = s * 0.55
        if ch in '35':
            gap |= poly((h, w), [(0, s + hook), (s + 1, s + hook), (s + 1, h - s - hook), (0, h - s - hook)])
        if ch == '6':
            gap |= poly((h, w), [(w - s - 1, s + hook), (w, s + hook), (w, t - half), (w - s - 1, t - half)])
        if ch == '9':
            gap |= poly((h, w), [(0, t + half), (s + 1, t + half), (s + 1, h - s - hook), (0, h - s - hook)])
        if ch == '3':
            gap |= poly((h, w), [(0, s + hook), (w * 0.36, s + hook), (w * 0.36, h - s - hook), (0, h - s - hook)])
            # the notch where the two bowls meet, on the right
            gap |= poly((h, w), [(w + 0.1, t - half * 0.7), (w - half * 0.7, t), (w + 0.1, t + half * 0.7)])
        return m & ~gap
    raise ValueError(ch)


def number_map(text, w, h, s, gap):
    """(fill, dark left edge) masks of a number, w a figure wide."""
    parts = []
    for ch in text:
        parts += [digit(ch, round(s * 1.6) if ch == '1' else w, h, s), np.zeros((h, gap), bool)]
    m = np.concatenate(parts[:-1], 1)
    left = m & ~np.pad(m, ((0, 0), (1, 0)))[:, :-1]
    return m, left


def dusa_number(px, tids, fill, edge, black):
    """DUSA's own 41 from its textures: masks of its fill, dark edge and outline."""
    m = np.concatenate([px[t] for t in tids], 0)
    return np.isin(m, fill), np.isin(m, edge), np.isin(m, black)


# ---------------------------------------------------------------- panels

TINY = {k: v.split() for k, v in {
    'S': '### #.. ### ..# ###', 'I': '# # # # #', 'N': '#..# ##.# #.## #..# #..#', 'C': '### #.. #.. #.. ###',
    'E': '### #.. ##. #.. ###', '1': '## .# .# .# .#', '9': '### #.# ### ..# ##.', '5': '### #.. ### ..# ###'}.items()}


def tiny(text):
    parts = []
    for ch in text:
        g = np.array([[c == '#' for c in row] for row in TINY[ch]])
        parts += [g, np.zeros((5, 1), bool)]
    return np.concatenate(parts[:-1], 1)


def hood_map(car):
    """72 x 72, read from in front of the car: the crest on its airbrushed ground."""
    cv = ground(72, 72, 36, 33, 34)
    cv[68:] = G2
    cv[70:] = G3
    cv[71:] = G4
    car.mascot(cv)
    for text, x in (('SINCE', 3), ('1995', 54)):
        m = tiny(text)
        put(cv, m, x, 24, sweep(m.shape, (N1, N2) if x < 36 else (N2, N3)))
    name = word(car.name, car.widths, 10, *car.strokes)
    h, w = name.shape
    x, y = (72 - w) // 2, 39
    plate = grown8(np.pad(name, 1))
    bars = np.zeros((10, w + 14), bool)
    for side in (np.s_[:5], np.s_[w + 9:]):
        for r in (1, 4, 7):
            bars[r:r + 2, side] = True
    solid = np.ones((h, w + 4), bool)
    put(cv, plate, x - 1, y - 1, BLACK)
    put(cv, solid, x - 2, y, BLACK)
    outlined(cv, bars, x - 7, y, sweep(bars.shape, (A0, A1, A2)))
    put(cv, solid[1:9], x - 2, y + 1, BLACK)
    counters = ~name & ~np.isin(cv[y:y + h, x:x + w], (BLACK,))
    put(cv, counters, x, y, G3)
    put(cv, name, x, y, sweep(name.shape, NAME))
    m = small(car.motto)
    box = np.ones((9, m.shape[1] + 4), bool)
    mx = (72 - m.shape[1]) // 2
    put(cv, box, mx - 2, y + 11, BLACK)
    put(cv, m, mx, y + 13, sweep(m.shape, GOLD))
    return cv


NUM_FILL, NUM_EDGE = A1, A3


def number_parts(car, base, roof):
    """(fill, edge, outline) masks of the car's number on the roof (48 x 48) or the door (48 x 40)."""
    if car.number == '41':
        if roof:
            return dusa_number(base, (28,), (13, 15), (14,), (12,))
        top, low = dusa_number(base, (37, 38), (8, 9), (10, 11), (0,)), dusa_number(base, (39,), (2,), (3,), (1,))
        return tuple(np.concatenate(p, 0) for p in zip(top, low))
    h, w, s, y = (36, 19, 7.4, 6) if roof else (28, 18, 6.4, 6)
    m, edge = number_map(car.number, w, h, s, 4 if roof else 4)
    x = (48 - m.shape[1]) // 2
    full = [np.zeros((48 if roof else 40, 48), bool) for _ in range(3)]
    put(full[0], m & ~edge, x, y, True)
    put(full[1], edge, x, y, True)
    out = grown(grown8(full[0] | full[1]))
    full[2] = out & ~full[0] & ~full[1]
    return tuple(full)


def roof_map(car, base):
    cv = ground(48, 48, 22, 22, 30, False)
    fill, edge, black = number_parts(car, base, True)
    cv[black], cv[edge], cv[fill] = BLACK, A2, A0
    return cv


def trunk_map(car):
    """80 x 40: the sponsor in big script over a banner."""
    cv = ground(80, 40, 40, 20, 40)
    y, x = np.mgrid[:40, :80] + 0.5
    cv[(x - 40) ** 2 / 26 ** 2 + y ** 2 / 2.2 ** 2 < 1] = G3
    text, font, size, first, width = car.script
    m = script(text, font, size, first, width)
    h, w = m.shape
    sx, sy = (80 - w) // 2 - 1, 5 if h < 26 else 4
    slab = np.array(car.banner_box, float)
    bx, by, bw = slab
    bx, by, bw = int(bx), int(by), int(bw)
    box = poly((40, 80), [(bx + 8, by), (bx + bw, by), (bx + bw - 8, by + 8), (bx, by + 8)])
    put(cv, grown8(box), 0, 0, BLACK)
    put(cv, box, 0, 0, X)
    t = small(car.banner)
    put(cv, t, bx + (bw - t.shape[1]) // 2, by + 2, A1)
    for k in range(3):                      # the checkered tail of the banner's flag
        put(cv, np.fromfunction(lambda r, q: ((q - k) // 2) % 2 == 0, (1, max(1, bx - 10))), 6 - k, by + 2 + 2 * k, BLACK)
    outlined(cv, m, sx, sy, bands(m.shape, GOLD), grow=lambda q: grown(q, 1) | grown8(q))
    return cv


# the sides: panel S0 above, S1 below the crease; the outline there is the body's own dark, as the Hornet's is
def side_map(car, flip):
    """136 x 24 of the rear quarter: a split bar, the name leaning, its flares, the motto below."""
    cv = np.full((24, 136), G0)
    cv[12:, 72:] = G1
    if flip:
        cv[:] = G0
        cv[12:, :72] = G1
    x0 = 28 if flip else 24
    span = 82
    bar = np.zeros((2, span), bool)
    bar[:, :span // 2 - 1] = bar[:, span // 2 + 2:] = True
    outlined(cv, bar, x0 + 1, 1, np.repeat([[A0], [A2]], span, 1))
    name = slanted(word(car.name, [round(w * car.side_wide) for w in car.widths], 7, 4, 2, 2))
    nx = x0 + 1 + (span - name.shape[1]) // 2
    outlined(cv, name, nx, 5, bands(name.shape, (N1, N2, N3)))
    motto = small(car.short)
    outlined(cv, motto, 76 if not flip else 36, 15, bands(motto.shape, (N1, N2)))
    for mark, x in ((car.flare, x0 - 12), (car.flare[:, ::-1], x0 + span + 4)):
        outlined(cv, mark > 0, x, 2, np.where(mark == 2, A2, A0))
    return cv


def flare_claws():
    """Three claw marks, the light edge above, each leaning out as the Hornet's wings do."""
    m = np.zeros((16, 9), int)
    for y in (0, 5, 10):
        for r, (a, b) in enumerate(((0, 9), (2, 9), (4, 9), (7, 9))):
            m[y + r, a:b] = 1
            m[y + r, a:a + 1] = 2
        m[y + 3, 7:9] = 2
    return m


def flare_stars():
    rows = ['....#....', '....#....', '...###...', '#########', '..#####..', '...###...', '..##.##..', '.#.....#.']
    s = np.array([[int(c == '#') for c in r] for r in rows])
    s[4:, :] *= 2
    s[4, 3:6] = 1
    return np.pad(s, ((1, 7), (0, 0)))


def tail_map(car, base):
    """The spoiler face over the plate: the Hornet's, its lettering ours."""
    h = np.concatenate([base[30], base[31]])
    cv = np.full(h.shape, G4)
    for v, r in ((1, BLACK), (8, A1), (9, A2), (10, A3), (13, G1), (14, G2), (15, G3)):
        cv[h == v] = r
    cv[8:, 14:82] = G4
    if car.flare is not CLAWS:
        cv[8:, 6:14] = cv[8:, 82:90] = G4
        for x in (5, 82):
            outlined(cv, car.flare[1:9] > 0, x, 11, np.where(car.flare[1:9] == 2, A2, A1))
    m = word(car.name, [round(w * 1.0) for w in car.widths], 9, 4, 2)
    x = (96 - m.shape[1]) // 2
    outlined(cv, m, x, 11, bands(m.shape, (N0, N1, N2, N3)))
    for bx in (x - 7, x + m.shape[1] + 2):
        for r in (12, 15, 18):
            outlined(cv, np.ones((2, 5), bool), bx, r, N2)
    return cv


CLAWS, STARS = flare_claws(), flare_stars()


# ---------------------------------------------------------------- colours

def rgb(hexstr):
    return np.array([int(hexstr[i:i + 2], 16) for i in (1, 3, 5)]) / 255


class Colours:
    """One livery: top (hood, roof, trunk), sides, the name's and the mascot's ramps (light, dark),
    extra (the banner), number (light, edge), net."""
    def __init__(self, top, top_dark, sides, name, gold, extra, number, net, outline='#000000', trunk=None,
                 white=None):
        self.top, self.top_dark, self.sides, self.name, self.gold = (
            rgb(top), rgb(top_dark), rgb(sides), [rgb(v) for v in name], [rgb(v) for v in gold])
        self.extra, self.number, self.net = rgb(extra), [rgb(v) for v in number], rgb(net)
        self.outline = rgb(outline)
        self.white = rgb(white) if white else self.extra
        self.script = [rgb(v) for v in trunk] if trunk else self.gold

    def ramp(self, ends, n):
        t = np.linspace(0, len(ends) - 1, n)
        return [ends[int(k)] + (ends[min(int(k) + 1, len(ends) - 1)] - ends[int(k)]) * (k % 1) for k in t]

    def top_roles(self, gold=None, x=None):
        g = self.ramp([self.top, self.top_dark], 5)
        table = [self.outline, *g, *self.ramp(self.name, 5), *self.ramp(gold or self.gold, 4),
                 self.extra if x is None else x]
        return np.array(table)

    def side_roles(self):
        s = self.sides
        dark = s * 0.28
        table = [dark, s, s * 0.55, s * 0.5, s * 0.4, s * 0.3, *[v * 0.95 for v in self.ramp(self.name, 5)],
                 *[v * 0.95 for v in self.ramp(self.gold, 4)], s]
        return np.array(table)

    def tail_roles(self):
        s = self.sides
        table = [(0, 0, 0), s, s * 0.5, s * 0.4, s * 0.3, s * 0.16, *[v * 0.85 for v in self.ramp(self.name, 5)],
                 *[v * 0.8 for v in self.ramp(self.gold, 4)], s]
        return np.array(table, float)


def ramp3(col):
    return tuple(col * 0.3), tuple(col), tuple(np.clip(col * 1.15 + 0.04, 0, 1))


def art_of(car, c, src, base):
    """Texture id -> colours, for one livery."""
    out = {}
    hood = c.top_roles(x=c.white)[hood_map(car)]
    out.update(zip((25, 26, 27), lv.split_cols(hood, (24,) * 3)))
    out[28] = c.top_roles(gold=[c.number[0], c.number[1]])[roof_map(car, base)]
    out[29] = c.top_roles(gold=c.script)[trunk_map(car)]
    scheme = scheme_of(c)
    door = np.concatenate([lv.recoloured(src.texpl, base, t, scheme) for t in (37, 38, 39)], 0)
    door[:] = door[:, :1]
    fill, edge, black = number_parts(car, base, False)
    light = np.ones((40, 1)) * 0.92
    light[12:24], light[24:] = 0.7, 0.55
    for m, col in ((black, np.zeros(3)), (fill, c.number[0]), (edge, c.number[1] * 0.9)):
        door[m] = (col * light)[np.where(m)[0]]
    out.update(zip((37, 38, 39), lv.split_rows(door, (12, 12, 16))))
    left, right = (c.side_roles()[side_map(car, f)] for f in (False, True))
    out[46], out[47], out[48], out[49] = left[:16, :40], left[:16, 40:64], left[:12, 64:], left[12:, 72:]
    out[42], out[41], out[40], out[43] = right[:12, :72], right[:16, 72:96], right[:16, 96:], right[12:, :64]
    tail = c.tail_roles()[tail_map(car, base)]
    out[30], out[31] = tail[:8], tail[8:]
    return out


GREYS = ((0, 0, 0), (0.42, 0.42, 0.42), (1, 1, 1))


def scheme_of(c):
    return lv.Scheme(ramp3(c.sides), ramp3(c.top), GREYS, tuple(c.net))


def tables_of(c, src, base, scheme=None):
    """DUSA's tables 2-7 in the livery's colours, the window net fading into the dark as the Hornet's does."""
    tables = lv.structural_tables(src.texpl, scheme or scheme_of(c))
    t = lv.cc.TEXTURES[lv.NET_TEX][3]
    hornet = lv.dusa_table(src.texpl, t, True)
    others = [np.unique(base[k]) for k in lv.cc.TEXTURES if k != lv.NET_TEX and lv.table_of(k) == t]
    for i in np.setdiff1d(base[lv.NET_TEX], np.concatenate(others)):
        tables[t][i] = lv.word(c.net * lv.unword(hornet[i]).max())
    return tables


def paint(car, src):
    """The car's paint, its automatic and manual liveries."""
    base = lv.dusa_pixels(src.texpl)
    return lv.assemble(car.title, src.texpl, [tables_of(c, src, base) for c in car.colours],
                       [art_of(car, c, src, base) for c in car.colours])


# ---------------------------------------------------------------- the cars

class Car:
    def __init__(self, title, name, widths, number, motto, short, script, banner, banner_box, mascot, flare, colours,
                 side_wide=1.3, strokes=(4, 3)):
        self.title, self.name, self.widths, self.number, self.motto, self.short = (
            title, name, widths, number, motto, short)
        self.script, self.banner, self.banner_box = script, banner, banner_box
        self.mascot, self.flare, self.colours, self.side_wide = mascot, flare, colours, side_wide
        self.strokes = strokes


def howling_wolf(cv):
    """A black wolf howling before a barred gold moon."""
    moon = disc(cv.shape, 37, 24, 15.6)
    put(cv, grown8(moon), 0, 0, BLACK)
    y = np.mgrid[:72, :72][0]
    put(cv, moon, 0, 0, stepped(np.clip((y - 8) / 34, 0, 1), GOLD))
    for r in (25, 28, 31, 34, 36):          # the moon barred toward the bottom, as the hornet's body is
        put(cv, moon & (y == r), 0, 0, BLACK)
    wolf = poly(cv.shape, [(17, 39), (20.4, 35.6), (20, 34.4), (22.6, 31), (22.4, 29.6), (25, 26.4), (25.4, 24), (22, 21.5),
                           (17.6, 16.6), (18.4, 15.6), (24, 16.6), (29, 18), (32, 16.4), (35.4, 12.6), (40, 8.2),
                           (43, 4.6), (45.6, 3), (48.6, 4.4), (49, 7), (46.8, 9.4), (45, 12.4), (42.8, 15.2),
                           (42.2, 17), (46.6, 15.2), (50, 12), (51.8, 13), (51, 16), (46.6, 20.4), (43, 22.4), (40, 25.4),
                           (41.4, 28.4), (39.6, 28.6), (42, 32), (40.4, 32.4), (44.4, 36), (43, 36.4), (47, 39)])
    put(cv, grown8(wolf), 0, 0, BLACK)
    put(cv, wolf, 0, 0, N2)
    # the back of the neck and under the jaw in shade, the muzzle, cheek and throat pale
    put(cv, wolf & poly(cv.shape, [(16, 40), (22, 28), (26, 22), (29, 23), (26, 31), (29, 31), (26, 40)]), 0, 0, N3)
    put(cv, wolf & poly(cv.shape, [(36, 16), (41, 12), (49, 6), (50, 9), (43, 17), (52, 12), (52, 17), (44, 23), (41, 26),
                                   (43, 32), (48, 40), (39, 40), (38, 34), (35, 32), (37, 27), (34, 25), (37, 21)]), 0, 0, N0)
    put(cv, wolf & poly(cv.shape, [(43, 40), (40, 33), (39, 27), (47, 19), (53, 14), (53, 18), (43, 27), (50, 40)]), 0, 0, N1)
    put(cv, poly(cv.shape, [(19.6, 17), (25, 18.2), (27, 20.4), (25, 21)]), 0, 0, BLACK)     # inside the ear
    put(cv, poly(cv.shape, [(45, 3), (49, 4), (49.4, 7), (47, 6.4)]), 0, 0, BLACK)           # nose
    for q, x in enumerate((33, 34, 35, 36, 37)):                                              # eye, shut
        cv[18 - (q + 1) // 2, x] = BLACK
    for x, y in ((29, 34), (30, 35), (30, 36), (33, 35), (34, 36), (34, 37), (25, 33), (26, 34)):
        cv[y, x] = BLACK


def hat_rabbit(cv):
    """A white rabbit in dark glasses coming out of a black top hat."""
    ears = poly(cv.shape, [(28, 22), (24.5, 12), (25, 5), (27.5, 3), (30.5, 7), (34, 20)],
                [(44, 22), (47.5, 12), (47, 5), (44.5, 3), (41.5, 7), (38, 20)])
    head = poly(cv.shape, [(28, 20), (32, 17), (40, 17), (44, 20), (45.5, 25), (43, 30), (41, 31), (31, 31), (29, 30), (26.5, 25)])
    body = ears | head
    put(cv, grown8(body), 0, 0, BLACK)
    put(cv, body, 0, 0, X)
    put(cv, poly(cv.shape, [(29.4, 17), (27, 11), (27, 6), (28.4, 6), (30, 10), (32, 17)],
                 [(42.6, 17), (45, 11), (45, 6), (43.6, 6), (42, 10), (40, 17)]), 0, 0, N2)
    put(cv, poly(cv.shape, [(27, 20), (45, 20), (45, 21), (44, 25), (38, 25), (36.6, 22), (35.4, 22), (34, 25), (28, 25),
                            (27, 21)]), 0, 0, BLACK)
    for x in (29, 39):
        cv[21, x:x + 3] = A0
        cv[22, x:x + 1] = A0
    cv[26, 34:38] = N3                     # nose, a crooked grin and two front teeth
    cv[27, 35:37] = N3
    cv[28, 31:41] = BLACK
    cv[27, 40:42] = BLACK
    cv[29, 34:38] = BLACK
    cv[29, 35], cv[29, 37] = X, X
    brim = poly(cv.shape, [(18, 29), (22, 28), (28, 30), (44, 30), (50, 28), (54, 29), (52, 32), (46, 34), (26, 34), (20, 32)])
    crown = poly(cv.shape, [(26, 33), (46, 33), (44, 40), (28, 40)])
    put(cv, brim | crown, 0, 0, BLACK)
    put(cv, poly(cv.shape, [(26, 35), (46, 35), (45.4, 37), (26.6, 37)]), 0, 0, A1)
    put(cv, poly(cv.shape, [(21, 30), (27, 31.6), (45, 31.6), (51, 30), (50, 31), (45, 32.6), (27, 32.6), (22, 31)]), 0, 0, A2)
    star = STARS[1:9] > 0
    for x, y in ((8, 9), (55, 9)):
        outlined(cv, star, x, y, np.where(STARS[1:9] == 2, A2, A0))


WHITE_GOLD = ('#ffffa0', '#ffe020', '#d08800')
WOLF = Car("Wolf '95", 'WOLF', [15, 12, 11, 11], '41', 'NIGHT PACK', 'PACK', ('Howler', 'FORTE.TTF', 20, 30, None),
           'COFFEE', (30, 29, 44), howling_wolf, CLAWS, [
               Colours('#f01818', '#780010', '#5818b8', ('#ffffff', '#90e0ff', '#1858c8'), WHITE_GOLD, '#200860',
                       ('#ffffff', '#8890b0'), '#ffe020', white='#ffffff'),
               Colours('#d8e0f0', '#7888b0', '#5818b8', ('#ff9060', '#f01818', '#800010'), WHITE_GOLD, '#5818b8',
                       ('#ffe020', '#d08000'), '#ffffff', white='#ffffff')], 1.35)
MAGIC = Car("Magic '95", 'MAGIC', [13, 11, 11, 4, 10], '33', 'SHOWTIME', 'SHOW', ('Hocus', 'HARLOWSI.TTF', 24, 34, None),
            'COLA', (40, 29, 35), hat_rabbit, STARS, [
                Colours('#8020e0', '#380878', '#10a830', ('#ffe0ff', '#ff60d0', '#b00880'), WHITE_GOLD, '#d01070',
                        ('#ffe020', '#d08000'), '#ff60d0', white='#ffffff'),
                Colours('#ff9010', '#b04800', '#10a830', ('#e8c0ff', '#9838ff', '#5810b8'), WHITE_GOLD, '#8020e0',
                        ('#ffffff', '#8890b0'), '#ffe020', white='#ffffff')], 1.25, (3, 2))
CARS = {6: MAGIC, 7: WOLF}
