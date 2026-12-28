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

sys.path.insert(0, os.path.dirname(__file__))
import crests as cr  # noqa: E402
import plain_liveries as pl  # noqa: E402
from crests import grown, grown8, poly, put  # noqa: E402
from plain_liveries import (BLACK, C1, C2, C3, C4, C5, G0, G1, G2, G3, NUM, NUM_EDGE, NUM_LINE, SIDE_WORD,  # noqa: E402
                            STRIPE, WHITE, WORD, WORD_LOW, Livery, edged, hard)

Sponsor = collections.namedtuple('Sponsor', 'script banner banner_box')
GOLD = ('#ffffa0', '#ffe020', '#d08800')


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


TWO, ONE = ((18, 34, 7, 7), (17, 28, 6.2, 6)), ((27, 36, 7.2, 6), (25, 29, 6, 6))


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


def sides_of(word, w, h, share, stripes, line=BLACK, top=5):
    """Both rear quarters: stripes(along, flip) painted by the car, its name over them."""
    out = []
    for flip in (False, True):
        cv = pl.side_ground(flip)
        plain = cv.copy()
        stripes(cv, np.arange(136)[::-1] if flip else np.arange(136))
        m = hard(word, w, h, share)
        x = (64 - w) // 2 + 4 if flip else 72 + (64 - w) // 2 - 4
        clear = grown8(grown8(np.pad(m, 2)))
        put(cv, clear, x - 2, top - 2, plain[top - 2:top - 2 + h + 4, x - 2:x + w + 2])
        edged(cv, m, x, top, SIDE_WORD, line)
        out.append(cv)
    return out


def tail_of(word, w, h, share, bars, line=BLACK):
    cv = pl.tail_ground()
    for k, role in enumerate(bars):
        cv[1 + 2 * k:2 + 2 * k + (len(bars) == 1), 6:90] = role
    edged(cv, hard(word, w, h, share), (96 - w) // 2, 15 - h // 2, SIDE_WORD, line)
    return cv


# ---------------------------------------------------------------- the cars

def wolf(src, base):
    hood, _, trunk, _, sides, tail = pl.wolf_maps(src, base)
    return hood, *_with(trunk, numbers(base, '41', None, None)), sides, tail


def _with(trunk, number):
    return number[0], trunk, number[1]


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
    sides = sides_of(word, 54, 16, 0.45, trail)
    return hood, *_with(np.zeros((40, 80), int), numbers(base, '8', *ONE)), sides, tail_of(word, 52, 13, 0.45, (C4, C3, C2))



SALSA = Sponsor(('Cinder', 'FORTE.TTF', 21, 31, None), 'SALSA', (32, 29, 42))
FIREBALL = ['#c01010', '#f04010', '#ff8020', '#ffc040', '#fff080']
GREEN_TOP, BLUE_TOP, BLACK_SIDES = ('#20b020', '#085808'), ('#2848e8', '#101870'), ('#202024', '#000000')
PURPLE = pl.PURPLE

CARS = {
    4: ("Phoenix '95", phoenix, [
        Livery(('#202028', '#000000'), ('#f02010', '#700000'), FIREBALL, '#ffe020', ('#ffe020', '#e08000', '#000000'),
               ('#f01028', '#f01028'), '#ffffff', sponsor=(SALSA, GOLD, '#d01010')),
        Livery(('#d01078', '#500030'), ('#ff8010', '#a03000'), FIREBALL, '#ffffff', ('#ffffff', '#a890b0', '#000000'),
               ('#f01028', '#f01028'), '#ffffff', sponsor=(SALSA, GOLD, '#200860'))]),
    6: ("Magic '95", pl.magic_maps, [
        Livery(GREEN_TOP, BLACK_SIDES, pl.STARS, '#e00018',
               sponsor=(Sponsor(cr.MAGIC.script, cr.MAGIC.banner, cr.MAGIC.banner_box), GOLD, '#d00018')),
        Livery(BLUE_TOP, BLACK_SIDES, pl.STARS, '#ff8820',
               sponsor=(Sponsor(cr.MAGIC.script, cr.MAGIC.banner, cr.MAGIC.banner_box), GOLD, '#d00018'))]),
    7: ("Wolf '95", wolf, [
        Livery(('#f01818', '#780010'), PURPLE, pl.GLOW, '#ffe020', ('#ffffff', '#8890b0', '#000000'), ('#ffffff', '#90d8ff'),
               '#c8f0ff', '#ffd020', crest=(cr.WOLF, pl.WOLF_AT)),
        Livery(('#d8e0f0', '#7888b0'), PURPLE, pl.GLOW, '#ffffff', ('#ffe020', '#d08000', '#000000'), ('#f01818', '#980010'),
               '#ff3828', '#ffd020', crest=(cr.WOLF, pl.WOLF_MT))]),
}


def paint(car, src):
    return pl.paint(CARS[car], src)
