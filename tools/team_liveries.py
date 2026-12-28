"""The '95 cars' paint as the user settled it (docs/liveries.md): Sega's own wordmark and emblem on the hood,
big and hard-edged (tools/plain_liveries.py), an invented sponsor of another trade on the trunk
(tools/crests.py), two loud colours split between the top and the sides, and the number painted straight on
the car.
"""
import collections
import functools
import os
import sys

import cv2
import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(__file__))
import car_convert as cc  # noqa: E402
import car_sheet as cs  # noqa: E402
import crests as cr  # noqa: E402
import liveries as lv  # noqa: E402
import plain_liveries as pl  # noqa: E402
from crests import grown, grown8, poly, put  # noqa: E402
from plain_liveries import (BLACK, C1, C2, C3, C4, C5, G0, G1, G2, G3, NUM, NUM_EDGE, NUM_LINE, OWN, SIDE_WORD,  # noqa: E402
                            STRIPE, WHITE, WORD, WORD_LOW, Livery, edged, hard)



DUSA = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'extracted', 'dusa')


# ---------------------------------------------------------------- the numbers, straight on the paint

def numbers(base, text, roof, door):
    """The roof (48 x 48) and the door (48 x 40, and where it is painted); roof, door: (figure's width, height,
    stroke, y). 41 is DUSA's own."""
    top, side, on = pl.ground(48, 48, 24, 24, 34), np.zeros((40, 48), int), np.zeros((40, 48), bool)
    top[:, :4] = top[:, 44:] = G0
    if text == '41':
        car = collections.namedtuple('Car', 'number')(text)
        for cv, is_roof in ((top, True), (side, False)):
            fill, edge, line = cr.number_parts(car, base, is_roof)
            cv[line], cv[edge], cv[fill] = NUM_LINE, NUM_EDGE, NUM
            if not is_roof:
                on = fill | edge | line
        return top, (side, on)
    for cv, (w, h, s, y) in ((top, roof), (side, door)):
        fill, left = cr.number_map(text, w, h, s, 4)
        x = (48 - fill.shape[1]) // 2
        edged(cv, fill, x, y, NUM, NUM_LINE, 2)
        put(cv, left, x, y, NUM_EDGE)
        if cv is side:
            put(on, grown(grown8(np.pad(fill, 3))), x - 3, y - 3, True)
    return top, (side, on)


TWO, BOWLS, ONE = ((18, 34, 7, 7), (17, 28, 6.2, 6)), ((18, 34, 6, 7), (17, 28, 5, 6)), ((27, 36, 7.2, 6), (25, 29, 6, 6))


# ---------------------------------------------------------------- CCE's art

@functools.cache
def trunk_word(src, car):
    """CCE's wordmark as its trunk has it."""
    p = pl.region(src, car, 0.06, 0.94, 0.85, 0.968, False)
    r, g, b = p[..., 0], p[..., 1], p[..., 2]
    if car in (2, 4):
        m = (r > 0.5) & (g < 0.35)
    elif car == 3:
        m = r > 0.45
    else:
        m = p.max(-1) < 0.3
        m[int(0.94 * len(m)):] = False
    n, labels, stats, _ = cv2.connectedComponentsWithStats(m.astype(np.uint8))
    h, w = m.shape
    keep = [k for k in range(1, n) if stats[k, 4] > 0.03 * stats[1:, 4].max() and stats[k, 0] > 2
            and stats[k, 0] + stats[k, 2] < w - 2 and stats[k, 1] + stats[k, 3] < h - 1 and stats[k, 1] > 1]
    return np.isin(labels, keep)


def hood_ground(cx=36, cy=36, r=44):
    cv = pl.ground(72, 72, cx, cy, r)
    cv[69:], cv[71:] = G2, G3
    return cv


def two_tone(cv, m, x, y, at):
    """The lower part of the lettering darker, a checkered row where the light turns."""
    low = m.copy()
    low[:at] = False
    low[at] &= np.arange(m.shape[1]) % 2 == 0
    put(cv, low, x, y, WORD_LOW)


def shadowed(cv, m, x, y, role, line=BLACK):
    put(cv, grown8(np.pad(m, 1)), x + 1, y + 1, BLACK)
    edged(cv, m, x, y, role, line)


# the rear quarter's lettered panels: texture -> where it lies on its side's canvas
QUARTERS = {False: {48: (64, 0), 49: (72, 12)}, True: {42: (0, 0), 43: (0, 12)}}
FINE = 6


@functools.cache
def quarter_places(flip, dusa=DUSA):
    """For every fine texel of a rear quarter's canvas, where on the car it is: (z toward the tail, height), nan off
    the lettered panels. The panels are cut on a slant by the wheel arch and narrow to the tail, so lettering
    drawn square on the canvas leans one way above the crease and the other below it."""
    out = np.full((24 * FINE, 136 * FINE, 2), np.nan)
    mesh = cs.dusa_mesh(dusa, False)
    middle = (mesh.verts.max(0) + mesh.verts.min(0)) / 2
    _, faces = cc.faces(open(os.path.join(dusa, 'POLYGON.BIN'), 'rb').read(), cc.BODY)
    for (idx, _, px, _, hf, vf, _), (_, tid, _) in zip(mesh.quads, faces):
        if tid not in QUARTERS[flip]:
            continue
        a, b, c, d = (mesh.verts - middle)[list(idx)]
        h, w = px.shape
        v, u = (np.mgrid[:h * FINE, :w * FINE] + 0.5) / np.array([h * FINE, w * FINE])[:, None, None]
        u, v = (1 - u if hf else u)[..., None], (1 - v if vf else v)[..., None]
        at = a * (1 - u) * (1 - v) + b * u * (1 - v) + c * u * v + d * (1 - u) * v
        x, y = QUARTERS[flip][tid]
        out[y * FINE:(y + h) * FINE, x * FINE:(x + w) * FINE] = at[..., [2, 1]]
    return out


def level(word):
    """word with every letter as tall as the tallest: a wordmark's arch leaves its middle letters too low to read in a race."""
    n, labels, stats, _ = cv2.connectedComponentsWithStats(word.astype(np.uint8))
    x, y, w, h = (stats[1:, k] for k in range(4))
    top, tall = y.min(), (y + h).max() - y.min()
    out = np.zeros(word.shape, bool)
    for k in range(1, n):
        a, b, c, d = stats[k, :4]
        letter = (labels[b:b + d, a:a + c] == k).astype(np.uint8)
        out[top:top + tall, a:a + c] |= cv2.resize(letter, (int(c), int(tall)), interpolation=cv2.INTER_NEAREST) > 0
    return out


def on_quarter(word, flip, z0, z1, y0, y1, bold, lean=0.0):
    """word (a big mask) as the canvas's texels, so that on the car it stands square between z0 and z1 and from
    y0 up to y1; bold: how much its strokes gain, as a share of its height."""
    ys, xs = np.where(word)
    m = word[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    pad = max(1, int(m.shape[0] * bold))
    m = np.pad(m, pad).astype(np.uint8)
    m = cv2.dilate(m, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (pad + 1, pad + 1))) > 0
    m = m[pad // 2:m.shape[0] - pad // 2, pad // 2:m.shape[1] - pad // 2]
    place = quarter_places(flip)
    t = (y1 - place[..., 1]) / (y1 - y0)
    s = (place[..., 0] - z0) / (z1 - z0)
    s = (1 - s if flip else s) + lean * (t - 0.5)
    ok = np.nan_to_num((s >= 0) & (s < 1) & (t >= 0) & (t < 1))
    full = np.zeros(ok.shape)
    full[ok] = m[(t[ok] * m.shape[0]).astype(int), (s[ok] * m.shape[1]).astype(int)]
    return full.reshape(24, FINE, 136, FINE).mean((1, 3)) > 0.5


def sides_of(word, stripes, line=BLACK, box=(1.64, 2.335, -0.115, 0.095), bold=0.05, lean=0.0, keep=3):
    """Both rear quarters: stripes(cv, along) painted by the car; its name clear of them, whose top keep rows go on over it."""
    out = []
    for flip in (False, True):
        cv = pl.side_ground(flip)
        plain = cv.copy()
        stripes(cv, np.arange(136)[::-1] if flip else np.arange(136))
        m = on_quarter(word, flip, *box, bold, lean)
        xs = np.where(m.any(0))[0]
        a, b = (0, xs.max() + 3) if flip else (xs.min() - 2, 136)
        cv[keep:, a:b] = plain[keep:, a:b]
        put(cv, grown8(m), 0, 0, line)
        put(cv, m, 0, 0, SIDE_WORD)
        out.append(cv)
    return out


# the cars whose rear quarters wear CCE's emblem: a race draws the panel about 50 pixels long, too few for their
# long names. () gives every car its name there.
EMBLEM_SIDES = (2, 4, 8)
UNIT = 400                                      # an emblem's pixels to a unit of the car
EMBLEM_AT = (1.5, 0.15)                         # its top left corner: z toward the tail, height


def emblem_sides(art, stripes, keep=3, clear=1.60):
    """Both rear quarters: stripes as in sides_of, then art, a picture of roles (-1: none), at its place on the car."""
    out = []
    for flip in (False, True):
        cv = pl.side_ground(flip)
        plain = cv.copy()
        stripes(cv, np.arange(136)[::-1] if flip else np.arange(136))
        place = quarter_places(flip)[FINE // 2::FINE, FINE // 2::FINE]
        cv[keep:] = np.where(np.nan_to_num(place[keep:, :, 0]) > clear, plain[keep:], cv[keep:])
        x = np.nan_to_num((place[..., 0] - EMBLEM_AT[0]) * UNIT, nan=-1).astype(int)
        y = np.nan_to_num((EMBLEM_AT[1] - place[..., 1]) * UNIT, nan=-1).astype(int)
        ok = (x >= 0) & (x < art.shape[1]) & (y >= 0) & (y < art.shape[0])
        roles = np.full(cv.shape, -1)
        roles[ok] = art[y[ok], x[ok]]
        cv[roles >= 0] = roles[roles >= 0]
        out.append(cv)
    return out


def on_side(points):
    """A polygon of an emblem's picture, from its points on the car (z, height)."""
    return poly((120, 380), [((z - EMBLEM_AT[0]) * UNIT, (EMBLEM_AT[1] - y) * UNIT) for z, y in points])


def swollen(m, by):
    """m grown by so many units of the car."""
    k = 2 * int(round(by * UNIT)) + 1
    return cv2.dilate(m.astype(np.uint8), cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (k, k))) > 0


def tail_of(word, w, h, share, bars, fill=SIDE_WORD):
    cv = pl.tail_ground()
    for k, role in enumerate(bars):
        cv[1 + 2 * k:2 + 2 * k + (len(bars) == 1), 6:90] = role
    edged(cv, hard(word, w, h, share), (96 - w) // 2, 15 - h // 2, fill, BLACK)
    return cv


# ---------------------------------------------------------------- the cars

def wolf(src, base):
    hood, _, trunk, _, _, tail = pl.wolf_maps(src, base)

    def pins(cv, along):
        cv[1] = cv[3:5] = STRIPE
    sides = sides_of(pl.wolf_word(src), pins, box=(1.70, 2.30, -0.125, 0.10), keep=2)
    return hood, *_with(trunk, numbers(base, '41', None, None)), sides, tail


def _with(trunk, number):
    return number[0], trunk, number[1]


def magic(src, base):
    hood, roof, trunk, door, _, _ = pl.magic_maps(src, base)
    word = pl.magic_word(src)
    m = hard(word, 57, 14, 0.45)
    m = m | np.pad(m, ((0, 0), (1, 0)))[:, :-1]     # its thin strokes at least two texels wide, or the race drops them
    tail = pl.tail_ground()
    for k, role in enumerate((C3, C2, C1)):
        tail[1 + 2 * k:2 + 2 * k, 4:92] = role
    put(tail, m, 20, 8, WHITE)
    for x in (10, 86):
        edged(tail, pl.star(tail.shape, x, 16, 6), 0, 0, C3, BLACK)

    def climbing(cv, along):                    # CCE's three stripes, climbing to the tail
        for k, role in enumerate((C3, C2, C1)):
            for q, a in enumerate(along):
                y = 13 + 3 * k - round(min(a, 96) * 0.115)
                cv[y:y + 2, q] = role
    return hood, roof, trunk, door, sides_of(word, climbing, box=(1.63, 2.335, -0.14, 0.085), bold=0.09), tail


FIRE = (C1, C2, C3, C4, C5)


def phoenix(src, base):
    word = trunk_word(src, 4)
    hood = hood_ground(36, 26, 40)
    y, x = np.mgrid[:72, :72] + 0.5

    def drop(k):
        """CCE's fireball, k of its size about its core: round below, drawn to a point above."""
        cx, cy, r = 36, 30, 15 * k
        body = np.hypot(x - cx, (y - cy) / 1.08) <= r
        return body | poly((72, 72), [(cx - r * 0.97, cy - r * 0.25), (cx - r * 0.12, cy - r * 1.95), (cx + r * 0.12, cy - r * 1.95),
                                      (cx + r * 0.97, cy - r * 0.25)])
    put(hood, grown8(grown8(drop(1.0))), 0, 0, BLACK)
    put(hood, grown(drop(1.0)), 0, 0, C5)
    for k, role in ((0.94, C1), (0.80, C2), (0.62, C3), (0.44, C4), (0.26, C5)):
        put(hood, drop(k), 0, 0, role)
    m = hard(word, 62, 27, 0.42)
    edged(hood, m, 5, 40, WORD, BLACK, 2)
    edged(hood, m, 5, 40, WORD, WHITE)

    def trail(cv, along):               # a comet's tail behind the name, its stripes ending one after another
        for k, role in enumerate((C4, C3, C2, C1)):
            for q, a in enumerate(along):
                if a > 12 + 7 * k:
                    cv[2 + 2 * k:4 + 2 * k, q] = role
    if 4 in EMBLEM_SIDES:                   # the fireball flying forward, its point to the tail
        art = np.full((120, 380), -1)

        def ball(k):
            t = np.linspace(np.pi * 0.42, np.pi * 1.58, 30)
            r, z, y = 0.108 * k, 1.90, -0.012
            return on_side([*((z + r * np.cos(a), y + r * np.sin(a)) for a in t), (z + 0.44 * k, y + 0.03 * k)])
        art[swollen(ball(1.0), 0.030)] = BLACK
        art[swollen(ball(1.0), 0.012)] = C5
        for k, role in ((0.94, C1), (0.76, C3), (0.50, C5)):
            art[ball(k)] = role
        sides = emblem_sides(art, trail, 2)
    else:
        sides = sides_of(level(word), trail, box=(1.60, 2.36, -0.125, 0.10), bold=0.02, keep=2)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '8', *ONE)), sides, tail_of(level(word), 72, 12, 0.5, (C4, C3, C2))



def ellipse(cx, cy, rx, ry, shape=(72, 72)):
    y, x = np.mgrid[:shape[0], :shape[1]] + 0.5
    return np.hypot((x - cx) / rx, (y - cy) / ry) <= 1


def gallop(src, base):
    """CCE's horseshoe, its two bars growing out of the name's Ls."""
    word = trunk_word(src, 2)
    hood = hood_ground(36, 30, 42)
    y, x = np.mgrid[:72, :72] + 0.5
    shoe = ellipse(36, 28, 22, 24) | ((np.abs(x - 36) <= 22 - np.maximum(y - 28, 0) * 0.10) & (y > 28) & (y < 60))
    hole = ellipse(36, 30, 11.5, 14) | ((np.abs(x - 36) <= 11.5 - np.maximum(y - 30, 0) * 0.06) & (y > 30))
    shoe &= ~hole
    put(hood, grown(shoe), 0, 0, C3)
    put(hood, shoe, 0, 0, C1)
    for side in (-1, 1):
        for k in range(3):                          # the nails
            cx, cy = 36 + side * (16.6 - 0.8 * k), 28 + 8 * k
            put(hood, ellipse(cx, cy, 2.2, 2.6), 0, 0, C2)
    m = hard(word, 62, 18, 0.45)
    ls = np.where(m[:3].any(0))[0]                  # the Ls stand above the other letters
    x0, y0 = 36 - int(round((ls.min() + ls.max() + 1) / 2)), 46
    x0 = int(np.clip(x0, 3, 72 - 62 - 3))
    both = np.zeros((72, 72), bool)
    put(both, m, x0, y0, True)
    both[24:y0 + 1, x0 + ls] = True
    edged(hood, both, 0, 0, WORD, NUM_LINE, 2)

    def bars(cv, along):
        cv[2:4], cv[5:7] = STRIPE, STRIPE
    if 2 in EMBLEM_SIDES:                   # the horseshoe on its side, open to the front as the car runs
        z, y = np.meshgrid(EMBLEM_AT[0] + (np.arange(380) + 0.5) / UNIT, EMBLEM_AT[1] - (np.arange(120) + 0.5) / UNIT)
        z, y = z - 2.12, y + 0.012

        def shoe_side(r, front):
            return np.where(z > 0, np.hypot(z / 1.15, y) <= r, (np.abs(y) <= r) & (z > front))
        shoe = shoe_side(0.114, -0.22) & ~shoe_side(0.044, -0.40)
        art = np.where(swollen(shoe, 0.018), NUM_LINE, -1)
        art[shoe] = STRIPE
        sides = emblem_sides(art, bars)
    else:
        sides = sides_of(word, bars)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '27', *TWO)), sides, tail_of(word, 46, 13, 0.45, (WHITE, WHITE))


def maximum(src, base):
    """MAX as big as the hood, over CCE's airbrushed fade from one colour to the next."""
    word = trunk_word(src, 3)
    y, x = np.mgrid[:72, :72]
    hood = cr.stepped(np.clip((y - 6) / 58, 0, 1), (C1, C2, C3))
    m = hard(word, 64, 40, 0.5)
    shadowed(hood, m, 3, 16, WORD)
    two_tone(hood, m, 3, 16, 25)

    def fade(cv, along):                            # blocks breaking up toward the front
        for q, a in enumerate(along):
            for r in range(3):
                if a > 56 or (a > 24 and ((a // 4) + r) % 2 == 0):
                    cv[2 + 3 * r:5 + 3 * r, q] = (C1, C2, C3)[r]
    sides = sides_of(word, fade)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '2', *ONE)), sides, tail_of(word, 40, 13, 0.5, (C1, C2, C3))


def oriole(src, base):
    """CCE's brush lettering, as big as the hood."""
    word = trunk_word(src, 5)
    hood = hood_ground(36, 38, 44)
    m = hard(word, 64, 44, 0.45)
    shadowed(hood, m, 3, 12, WORD, C1)
    for k, role in enumerate((C2, C3)):              # a brush stroke under it
        put(hood, poly((72, 72), [(10 + 4 * k, 60 + 3 * k), (64 - 3 * k, 58 + 3 * k), (60 - 3 * k, 61 + 3 * k), (8 + 4 * k, 62 + 3 * k)]), 0, 0, role)

    def feathers(cv, along):                        # barred like a wing
        for q, a in enumerate(along):
            if a > 6:
                cv[1:3, q] = C2
            for r in range(6):
                if a > 14 and (a + r) % 9 < 6 - r * 0.5:
                    cv[4 + r, q] = C3 if r > 2 else C2
    sides = sides_of(word, feathers)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '16', *BOWLS)), sides, tail_of(word, 36, 14, 0.45, (C2, C3))


def balance(src, base):
    """CCE's triangle, poised on the name."""
    word = trunk_word(src, 8)
    hood = hood_ground(36, 28, 40)
    tri = poly((72, 72), [(36, 4), (57, 37), (15, 37)])
    put(hood, grown8(grown8(tri)), 0, 0, WORD)
    put(hood, tri, 0, 0, C1)
    put(hood, poly((72, 72), [(36, 4), (57, 37), (38, 37)]), 0, 0, C2)       # its far face in shade
    put(hood, poly((72, 72), [(36, 4), (36.8, 4), (24, 34), (18, 34)]), 0, 0, C3)
    m = hard(word, 66, 26, 0.42)
    edged(hood, m, 3, 41, WORD, WHITE)

    def pennants(cv, along):
        for q, a in enumerate(along):
            t = a % 12
            for r in range(8):
                if a > 10 and abs(t - 5.5) <= (r + 1) * 0.65:
                    cv[2 + r, q] = STRIPE if t < 6 else C2
    if 8 in EMBLEM_SIDES:
        tri = on_side([(1.98, 0.105), (2.17, -0.125), (1.79, -0.125)])
        art = np.where(swollen(tri, 0.020), BLACK, -1)
        art[tri] = STRIPE
        art[on_side([(1.98, 0.105), (2.17, -0.125), (2.00, -0.125)])] = C2
        sides = emblem_sides(art, pennants, 0, 1.3)
    else:
        sides = sides_of(word, pennants, line=C4)
    tail = tail_of(word, 52, 14, 0.42, (C1,), WHITE)
    for cx in (13, 83):
        put(tail, poly(tail.shape, [(cx, 10), (cx + 6, 21), (cx - 6, 21)]), 0, 0, C1)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '99', *BOWLS)), sides, tail


# ---------------------------------------------------------------- the trunks: five products, each sold its own way

T0, T1, T2, T3, T4, T5, T6, T7 = range(OWN, OWN + 8)


def lettered(text, font, size, angle=0.0, wide=1.0):
    """text in a Windows font without smoothing, turned by angle (degrees, to the left), cropped."""
    k = 6
    f = ImageFont.truetype(os.path.join(lv.FONTS, font), size * k)
    img = Image.new('L', (int(f.getlength(text)) + 4 * size * k, 4 * size * k))
    ImageDraw.Draw(img).text((2 * size * k, 2 * size * k), text, fill=255, font=f, anchor='lm')
    img = img.resize((int(img.width * wide), img.height)).rotate(angle, expand=True, resample=Image.BICUBIC)
    m = np.array(img.crop(img.getbbox())).astype(float) / 255
    return cv2.resize(m, (max(1, round(m.shape[1] / k)), max(1, round(m.shape[0] / k))), interpolation=cv2.INTER_AREA) > 0.5


def row(text, font, sizes, angles, gap, width):
    """[(letter, x)] of text across the trunk, each letter of its own size and turn, narrowed to fit in width."""
    for wide in np.arange(1, 0.4, -0.03):
        letters = [lettered(ch, font, s, a, wide) for ch, s, a in zip(text, sizes, angles)]
        total = sum(m.shape[1] for m in letters) + gap * (len(text) - 1)
        if total <= width:
            break
    xs = (80 - total) // 2 + np.cumsum([0] + [m.shape[1] + gap for m in letters[:-1]])
    return [(m, int(x)) for m, x in zip(letters, xs)]


def lit(m, roles):
    return cr.bands(m.shape, roles)


def cola():
    """Version 1's Hocus Cola: script over a slanted flag."""
    return np.array([BLACK, G0, G1, G1, G2, G3, 0, 0, 0, 0, 0, T0, T1, T2, T3, T4])[cr.trunk_map(cr.MAGIC)]


def trunk_ground():
    return pl.ground(80, 40, 40, 20, 44)


def salsa():
    """Cinder on a chili pepper as long as the trunk, its tip alight."""
    cv = trunk_ground()
    t = np.linspace(0, 1, 40)
    x = 9 + 60 * t
    mid = 25.5 + 7.5 * np.sin(np.pi * (0.12 + 0.88 * t)) - 5 * t ** 3 * 1.6
    half = 6.6 * np.clip(1 - t ** 2.6, 0, 1) ** 0.7 * np.clip(0.55 + 3 * t, 0, 1)
    body = poly((40, 80), [*zip(x, mid - half), *zip(x[::-1], (mid + half)[::-1])])
    flame = poly((40, 80), [(63, 30), (62, 22), (66, 25), (67, 20), (70, 23), (73, 17), (75, 23), (78, 21), (76, 27), (72, 32), (66, 33)])
    core = poly((40, 80), [(65, 29), (66, 25), (69, 26), (72, 23), (73, 27), (71, 30), (67, 31)])
    stem = poly((40, 80), [(12, 23), (8, 22), (4, 25), (2, 23), (5, 19), (10, 18), (14, 20), (15, 34), (11, 33)])
    edged(cv, flame, 0, 0, T3, BLACK)
    put(cv, core, 0, 0, T1)
    edged(cv, body, 0, 0, T4, BLACK)
    y = np.mgrid[:40, :80][0]
    middle = np.interp(np.arange(80) + 0.5, x, mid)
    put(cv, body & (y > middle + 1.5), 0, 0, T5)
    put(cv, body & (np.abs(y - middle + 2.4) < 0.8) & (np.arange(80) % 23 > 3), 0, 0, T6)
    edged(cv, stem, 0, 0, T7, BLACK)
    m = lettered('Cinder', 'FORTE.TTF', 25)
    edged(cv, m, (80 - m.shape[1]) // 2 - 3, 3, lit(m, (T0, T1, T2)), BLACK)
    word = cr.small('SALSA')
    edged(cv, word, 29, 30, WHITE, BLACK)
    return cv


def syrup():
    """An old tin's label: an oval in a rope border, the name across it on a ribbon."""
    cv = trunk_ground()
    oval = [ellipse(40, 20, rx, ry, (40, 80)) for rx, ry in ((36, 19), (34.6, 17.8), (32.4, 15.8), (31.2, 14.8))]
    y, x = np.mgrid[:40, :80]
    put(cv, oval[0], 0, 0, BLACK)
    put(cv, oval[1], 0, 0, np.where((x + y) % 4 < 2, T1, T2))
    put(cv, oval[2], 0, 0, BLACK)
    put(cv, oval[3], 0, 0, T0)
    for cx in (28, 40, 52):                         # drops of it, over the name
        drop = ellipse(cx, 9, 1.9, 2.1, (40, 80)) | poly((40, 80), [(cx - 1.6, 8.6), (cx, 4.4), (cx + 1.6, 8.6)])
        put(cv, drop, 0, 0, T4)
    for s in (-1, 1):                               # the ribbon's tails
        edged(cv, poly((40, 80), [(40 + s * 30, 15), (40 + s * 39.5, 15), (40 + s * 36.5, 21), (40 + s * 39.5, 27), (40 + s * 30, 27)]), 0, 0, T5, BLACK)
    band = np.zeros((40, 80), bool)
    band[12:26, 5:75] = True
    edged(cv, band, 0, 0, T3, BLACK)
    m = lettered('STIRRUP', 'COOPBL.TTF', 16)
    if m.shape[1] > 66:
        m = hard(m, 66, m.shape[0])
    put(cv, m, (80 - m.shape[1]) // 2, 19 - m.shape[0] // 2, WHITE)
    word = cr.small('SYRUP')
    put(cv, word, (80 - word.shape[1]) // 2, 28, T4)
    return cv


def gum():
    """A comic-book bang with the name bursting out of it."""
    cv = trunk_ground()
    a = np.radians(np.arange(36) * 10 + 4)
    jag = np.where(np.arange(36) % 2, 1.0, 0.70) * (0.90 + 0.10 * np.sin(np.arange(36) * 2.4))

    def bang(k):
        return poly((40, 80), list(zip(40 + 39 * k * jag * np.cos(a), 20 + 20 * k * jag * np.sin(a))))

    edged(cv, bang(1.0), 0, 0, T0, BLACK)
    put(cv, bang(0.80), 0, 0, T1)
    letters = row('KERPLOW', 'ariblk.ttf', (18, 17, 16, 16, 16, 17, 18), (0,) * 7, 1, 76)
    for (m, x), dy in zip(letters, (2, 0, -1, -2, -1, 0, 2)):     # they swell toward the ends
        edged(cv, m, x, 15 - m.shape[0] // 2 + dy, lit(m, (T2, T3)), BLACK)
    word = lettered('GUM!', 'SHOWG.TTF', 12)
    edged(cv, word, 41 - word.shape[1] // 2, 27, WHITE, BLACK)
    return cv


def slanted(m, lean):
    """m leaning to the right, its top row lean texels ahead of its foot."""
    h, w = m.shape
    out = np.zeros((h, w + lean), bool)
    for y in range(h):
        k = round(lean * (h - 1 - y) / (h - 1))
        out[y, k:k + w] = m[y]
    return out


def fitted(text, font, w, h, share=0.5):
    """text drawn big, then brought to w by h texels."""
    return hard(lettered(text, font, 60), w, h, share)


def small_on(cv, text, x, y, role, wide=1):
    m = np.repeat(cr.small(text), wide, 1)
    put(cv, m, x - m.shape[1] // 2, y, role)


def tools():
    """A tool maker's plate: the name leaning over a solid block, speed lines running into it."""
    cv = np.full((40, 80), T0)
    cv[:, :2] = cv[:, 78:] = T1
    block = poly((40, 80), [(13, 3), (80, 3), (80, 27), (5, 27)])
    put(cv, block, 0, 0, T2)
    for y in (5, 11, 17, 23):                       # the lines the block leaves behind it
        put(cv, poly((40, 80), [(0, y), (16 - y / 3.5, y), (15 - y / 3.5, y + 3), (0, y + 3)]), 0, 0, T2)
    m = slanted(fitted('BOLTARO', 'impact.ttf', 61, 18, 0.56), 5)
    put(cv, m, 13, 7, T4)                           # its shadow
    put(cv, m, 12, 6, T3)
    small_on(cv, 'TOOLS', 42, 30, T2, 2)
    return cv


def tires():
    """A tire maker's: heavy letters standing on a tread, a checkered flag's edge above."""
    cv = np.full((40, 80), T0)
    y, x = np.mgrid[:40, :80]
    cv[:6] = np.where((x[:6] // 4 + y[:6] // 3) % 2 == 0, T4, T3)
    m = fitted('GRIVEX', 'ariblk.ttf', 72, 17)
    edged(cv, m, 4, 9, T2, T4)
    cv[28:] = T4
    small_on(cv, 'TIRES', 40, 30, T3, 2)
    return cv


def plugs():
    """A spark plug maker's: a bolt splitting the trunk, the name across it."""
    cv = np.full((40, 80), T0)
    cv[:, :2] = cv[:, 78:] = T1
    bolt = poly((40, 80), [(52, -2), (24, 20), (38, 20), (22, 42), (62, 15), (46, 15), (72, -2)])
    edged(cv, bolt, 0, 0, T2, T4)
    m = fitted('VOLTAK', 'impact.ttf', 70, 19)
    edged(cv, m, 5, 7, T3, T4, 2)
    small_on(cv, 'PLUGS', 58, 31, T4)
    return cv


def oil():
    """An oil company's: a band from edge to edge between two rules, the name knocked out of it."""
    cv = np.full((40, 80), T0)
    put(cv, poly((40, 80), [(0, 6), (40, 2), (80, 6), (80, 28), (40, 32), (0, 28)]), 0, 0, T4)
    put(cv, poly((40, 80), [(0, 8), (40, 4), (80, 8), (80, 26), (40, 30), (0, 26)]), 0, 0, T2)
    m = fitted('KRANZO', 'ROCKEB.TTF', 72, 15)
    out = np.zeros((40, 80), bool)                  # the letters as tall as the band, tallest in its middle
    for q in range(72):
        tall = 15 + round(4 * (1 - abs(q - 35.5) / 36))
        rows = (np.arange(tall) + 0.5) * 15 / tall
        out[17 - tall // 2:17 - tall // 2 + tall, 4 + q] = m[rows.astype(int), q]
    edged(cv, out, 0, 0, T3, T4)
    small_on(cv, 'MOTOR OIL', 40, 33, T4)
    return cv


# the colours of each trunk's own roles, from T0
COLA = ('#ffffa0', '#f8e830', '#e8c010', '#d08800', '#d00018')
SALSA = ('#ffffa0', '#ffe020', '#e08800', '#ff7010', '#e81818', '#900008', '#ff9080', '#20a030')
SYRUP = ('#fff4d0', '#ffd040', '#b06000', '#e01020', '#a04808', '#900010')
GUM = ('#ffffff', '#ffe020', '#ff60b0', '#d00060')
TOOLS = ('#f4f4f4', '#9090a0', '#e01020', '#ffffff', '#000000'), ('#18a0e8', '#084880', '#ff7010', '#ffffff', '#000000')
TIRES = ('#ff7010', '#902800', '#ffffff', '#ffffff', '#000000'), ('#18a0e8', '#084880', '#ffffff', '#ffffff', '#000000')
PLUGS = ('#ffd800', '#c07800', '#ffffff', '#e01020', '#000000'), ('#ff8010', '#a83800', '#ffd800', '#ffffff', '#000000')
OIL = ('#ffd800', '#c07800', '#e01020', '#ffffff', '#000000'), ('#ff8010', '#a83800', '#1848c8', '#ffffff', '#000000')

# the Balance's trunk and the Oriole's, two designs of each: (map, its colours on the automatic and the manual car)
BALANCE_TRUNK = ((tools, TOOLS), (tires, TIRES))[1]
ORIOLE_TRUNK = ((plugs, PLUGS), (oil, OIL))[0]


FIREBALL = ['#c01010', '#f04010', '#ff8020', '#ffc040', '#fff080']
GREEN_TOP, BLUE_TOP, BLACK_SIDES = ('#20b020', '#085808'), ('#2848e8', '#101870'), ('#202024', '#000000')
PURPLE = pl.PURPLE

CARS = {
    2: ("Gallop '95", gallop, [
        Livery(('#f4f4f4', '#8088a0'), ('#1828a0', '#040838'), ['#000000', '#f4f4f4', '#f4f4f4'], '#e01020',
               ('#e01020', '#900010', '#ffffff'), ('#e01020', '#e01020'), '#ffffff', '#e01020',
               sponsor=(syrup, SYRUP)),
        Livery(('#e01020', '#700008'), ('#f4f4f4', '#808898'), ['#ffffff', '#e01020', '#000000'], '#1828a0',
               ('#1828a0', '#081050', '#ffffff'), ('#1828a0', '#1828a0'), '#e01020', '#1828a0',
               sponsor=(syrup, SYRUP))]),
    3: ("Max '95", maximum, [
        Livery(('#ffd800', '#c08000'), ('#009088', '#003838'), ['#ffd800', '#fff090', '#ffffff'], '#e01020',
               ('#e01020', '#900010', '#000000'), ('#f01828', '#a00018'), '#ffffff',
               sponsor=(gum, GUM)),
        Livery(('#00a8a0', '#004848'), ('#f03090', '#700038'), ['#00a8a0', '#60d8c8', '#ffffff'], '#ffe020',
               ('#ffe020', '#d08000', '#000000'), ('#f03090', '#a00858'), '#ffe020',
               sponsor=(gum, GUM))]),
    5: ("Oriole '95", oriole, [
        Livery(('#ffd800', '#c07800'), ('#202024', '#000000'), ['#ffffff', '#ff8010', '#e01020'], '#ff8010',
               ('#e01020', '#900010', '#000000'), ('#000000', '#000000'), '#ffd800',
               sponsor=(ORIOLE_TRUNK[0], ORIOLE_TRUNK[1][0])),
        Livery(('#ff8010', '#a83800'), ('#1848c8', '#081848'), ['#000000', '#ffd800', '#ffffff'], '#ffe020',
               ('#ffffff', '#8890b0', '#000000'), ('#ffffff', '#ffffff'), '#ffffff',
               sponsor=(ORIOLE_TRUNK[0], ORIOLE_TRUNK[1][1]))]),
    4: ("Phoenix '95", phoenix, [
        Livery(('#202028', '#000000'), ('#f02010', '#700000'), FIREBALL, '#ffe020', ('#ffe020', '#e08000', '#000000'),
               ('#f01028', '#f01028'), '#ffffff', sponsor=(salsa, SALSA)),
        Livery(('#d01078', '#500030'), ('#ff8010', '#a03000'), FIREBALL, '#ffffff', ('#ffffff', '#a890b0', '#000000'),
               ('#f01028', '#f01028'), '#ffffff', sponsor=(salsa, SALSA))]),
    6: ("Magic '95", magic, [
        Livery(GREEN_TOP, BLACK_SIDES, pl.STARS, '#e00018',
               sponsor=(cola, COLA)),
        Livery(BLUE_TOP, BLACK_SIDES, pl.STARS, '#ff8820',
               sponsor=(cola, COLA))]),
    7: ("Wolf '95", wolf, [
        Livery(('#f01818', '#780010'), PURPLE, pl.GLOW, '#ffe020', ('#ffffff', '#8890b0', '#000000'), ('#ffffff', '#90d8ff'),
               '#c8f0ff', '#ffd020', crest=(cr.WOLF, pl.WOLF_AT)),
        Livery(('#d8e0f0', '#7888b0'), PURPLE, pl.GLOW, '#ffffff', ('#ffe020', '#d08000', '#000000'), ('#f01818', '#980010'),
               '#ff3828', '#ffd020', crest=(cr.WOLF, pl.WOLF_MT))]),
    8: ("Balance '95", balance, [
        Livery(('#f4f4f4', '#9090a0'), ('#ff7010', '#902800'), ['#ff7010', '#c03800', '#ffc080', '#000000'], '#e01020',
               ('#e01020', '#900010', '#000000'), ('#000000', '#000000'), '#ffffff',
               sponsor=(BALANCE_TRUNK[0], BALANCE_TRUNK[1][0])),
        Livery(('#18a0e8', '#084880'), ('#f0f0f4', '#707088'), ['#ff7010', '#c03800', '#ffc080', '#ffffff'], '#ff7010',
               ('#ff7010', '#b03800', '#ffffff'), ('#000000', '#000000'), '#000000', '#ff7010',
               sponsor=(BALANCE_TRUNK[0], BALANCE_TRUNK[1][1]))]),
}


def paint(car, src):
    """The paint of car (from 1), its automatic and manual liveries (liveries.Paint)."""
    return pl.paint(CARS[car], src)


# ---------------------------------------------------------------- the art for the pictures, four times finer

# the art's canvases: each texture's place in its own, (x, y)
CANVASES = (
    {25: (0, 0), 26: (24, 0), 27: (48, 0)}, {28: (0, 0)}, {29: (0, 0)}, {37: (0, 0), 38: (0, 12), 39: (0, 24)},
    {46: (0, 0), 47: (40, 0), 48: (64, 0), 49: (72, 12)}, {42: (0, 0), 41: (72, 0), 40: (96, 0), 43: (0, 12)},
    {30: (0, 0), 31: (0, 8)})


def undithered(ids, colours):
    """A picture of colour numbers with its checkered texels in the mean of the two colours: (ids, colours)."""
    p = np.pad(ids, 1, mode='edge')
    mid = p[1:-1, 1:-1]
    beside = np.stack([p[:-2, 1:-1], p[2:, 1:-1], p[1:-1, :-2], p[1:-1, 2:]])
    corners = np.stack([p[:-2, :-2], p[:-2, 2:], p[2:, :-2], p[2:, 2:]])
    colours, out, made = list(colours), ids.copy(), {}
    for y, x in np.argwhere((beside != mid).all(0) & ((corners == mid).sum(0) >= 2)):
        values, n = np.unique(beside[:, y, x], return_counts=True)
        if n.max() < 3:
            continue
        a, b = int(ids[y, x]), int(values[n.argmax()])
        key = (min(a, b), max(a, b))
        if key not in made:
            made[key] = len(colours)
            colours.append((colours[a] + colours[b]) / 2)
        out[y, x] = made[key]
        for v, u in ((y - 1, x), (y + 1, x), (y, x - 1), (y, x + 1)):
            if 0 <= v < ids.shape[0] and 0 <= u < ids.shape[1] and ids[v, u] == b:
                out[v, u] = made[key]
    return out, np.array(colours)


def doubled(m):
    """A picture of colour numbers twice as big, its diagonal steps cut across (Scale2x)."""
    p = np.pad(m, 1, mode='edge')
    up, down, left, right = p[:-2, 1:-1], p[2:, 1:-1], p[1:-1, :-2], p[1:-1, 2:]
    out = np.repeat(np.repeat(m, 2, 0), 2, 1)
    edge = (up != down) & (left != right)
    for (r, c), a, b in (((0, 0), up, left), ((0, 1), up, right), ((1, 0), down, left), ((1, 1), down, right)):
        out[r::2, c::2] = np.where(edge & (a == b), a, m)
    return out


def smooth(paint, manual):
    """A paint's art textures four times finer, for the pictures of the car, which show it bigger than a race does:
    texture id -> colours. Its edges lose their steps and its airbrushing its checkers."""
    out = {}
    for canvas in CANVASES:
        images = {tid: paint.rgb(tid, manual) for tid in canvas}
        w = max(x + images[t].shape[1] for t, (x, y) in canvas.items())
        h = max(y + images[t].shape[0] for t, (x, y) in canvas.items())
        whole = np.zeros((h, w, 3))
        for tid, (x, y) in canvas.items():
            whole[y:y + images[tid].shape[0], x:x + images[tid].shape[1]] = images[tid]
        colours, ids = np.unique(whole.reshape(-1, 3), axis=0, return_inverse=True)
        ids, colours = undithered(ids.reshape(h, w), colours)
        big = colours[doubled(doubled(ids))]
        for tid, (x, y) in canvas.items():
            hh, ww = images[tid].shape[:2]
            out[tid] = big[4 * y:4 * (y + hh), 4 * x:4 * (x + ww)]
    return out
