"""The '95 Wolf and Magic from Sega's own art (docs/liveries.md): CCE's wordmarks, stars, stripes and number
panel, put on DUSA's body in hard pixels and a few flat colours, as DUSA's cars are painted. One idea a car,
no mascots. CARS wears CCE's colours (version 2); MIXED (version 3) wears those of tools/crests.py
(version 1) and its sponsors on the trunk.
"""
import functools
import os
import sys

import cv2
import numpy as np

sys.path.insert(0, os.path.dirname(__file__))
import crests as cr  # noqa: E402
import liveries as lv  # noqa: E402
from crests import grown, grown8, poly, put, rgb, stepped  # noqa: E402

BLACK, G0, G1, G2, G3, WHITE, GREY, C1, C2, C3, C4, C5, \
    NUM, NUM_EDGE, NUM_LINE, WORD, WORD_LOW, SIDE_WORD, STRIPE = range(19)
# G: the ground, light to dark; C: the car's own colours; the rest named by what they paint


# ---------------------------------------------------------------- CCE's art in hard pixels

def region(src, car, x0, x1, z0, z1, turned):
    """CCE's car from above between fractions of its picture, turned to read upright."""
    img, _ = lv.cce_top(src, car)
    h, w = img.shape[:2]
    part = img[int(z0 * h):int(z1 * h), int(x0 * w):int(x1 * w)]
    return part[::-1, ::-1] if turned else part


def hard(mask, width, height=None, share=0.5):
    """A big mask at width texels across, each texel in where it covers more than share; cropped to itself."""
    ys, xs = np.where(mask)
    m = mask[ys.min():ys.max() + 1, xs.min():xs.max() + 1].astype(float)
    height = height or max(1, round(m.shape[0] * width / m.shape[1]))
    return cv2.resize(m, (width, height), interpolation=cv2.INTER_AREA) > share


def biggest(m, share):
    n, labels, stats, _ = cv2.connectedComponentsWithStats(m.astype(np.uint8))
    areas = stats[:, cv2.CC_STAT_AREA].copy()
    areas[0] = 0
    return np.isin(labels, [k for k in range(1, n) if areas[k] > share * areas.max()])


@functools.cache
def wolf_word(src):
    """CCE's Wolf, from its trunk, where nothing is cut."""
    p = region(src, 7, 0.2, 0.8, 0.865, 0.965, False)
    return biggest((p.min(-1) > 0.55), 0.1)


@functools.cache
def magic_word(src):
    """CCE's magic, the black inside its white line, from the trunk."""
    p = region(src, 6, 0.12, 0.88, 0.865, 0.965, False)
    dark = p.max(-1) < 0.22
    white = cv2.dilate((p.min(-1) > 0.6).astype(np.uint8), np.ones((15, 15), np.uint8)) > 0
    keep = biggest(dark & (cv2.blur(white.astype(float), (31, 31)) > 0.3), 0.03)
    return keep


def star(shape, cx, cy, r, turn=0.0, inner=0.40):
    a = np.radians(-90 + turn + 36 * np.arange(10))
    rr = np.where(np.arange(10) % 2 == 0, r, r * inner)
    return poly(shape, list(zip(cx + rr * np.cos(a), cy + rr * np.sin(a))))


def edged(cv, m, x, y, fill, line, n=1):
    """m in fill, a line n texels wide round it."""
    p = np.pad(m, n + 1)
    g = p
    for k in range(n):
        g = grown8(g) if k % 2 == 0 else grown(g)
    put(cv, g, x - n - 1, y - n - 1, line)
    put(cv, m, x, y, fill)


def ground(w, h, cx, cy, r):
    y, x = np.mgrid[:h, :w] + 0.5
    cv = stepped(np.clip(1 - np.hypot(x - cx, y - cy) / r, 0, 1) * 0.9, (G0, G1, G2))
    cv[:, :2] = cv[:, w - 2:] = G2
    cv[:, 2:4] = cv[:, w - 4:w - 2] = G1
    return cv


def rounded(shape, x0, y0, x1, y1, r):
    m = np.zeros(shape, bool)
    y, x = np.mgrid[:shape[0], :shape[1]] + 0.5
    dx = np.maximum(np.maximum(x0 + r - x, x - (x1 - r)), 0)
    dy = np.maximum(np.maximum(y0 + r - y, y - (y1 - r)), 0)
    m[(np.hypot(dx, dy) <= r) & (x > x0) & (x < x1) & (y > y0) & (y < y1)] = True
    return m


# ---------------------------------------------------------------- the Wolf

def wolf_panel(cv, x0, y0, x1, y1, r):
    """CCE's number panel: a white line round a glow, from the car's red through orange to white."""
    put(cv, rounded(cv.shape, x0, y0, x1, y1, r), 0, 0, WHITE)
    inner = rounded(cv.shape, x0 + 1, y0 + 1, x1 - 1, y1 - 1, r - 1)
    y, x = np.mgrid[:cv.shape[0], :cv.shape[1]] + 0.5
    t = np.hypot((x - (x0 + x1) / 2) / (x1 - x0), (y - (y0 + y1) / 2) / (y1 - y0)) * 2
    put(cv, inner, 0, 0, stepped(np.clip((t - 0.45) / 0.72, 0, 1), (WHITE, C3, C2, C1)))


def wolf_maps(src, base):
    word = wolf_word(src)
    hood = ground(72, 72, 36, 38, 44)
    hood[69:] = G2
    hood[71:] = G3
    m = hard(word, 62, 34)
    x, y = 5, 17
    put(hood, grown8(np.pad(m, 1)), x + 1, y + 1, BLACK)       # a hard shadow, down and right
    edged(hood, m, x, y, WORD, BLACK)
    low = m.copy()
    low[:23] = False
    low[23] &= np.arange(m.shape[1]) % 2 == 0     # a checkered row where the light turns
    put(hood, low, x, y, WORD_LOW)
    t = cr.small('MOTOR SPORTS')
    put(hood, t, (72 - t.shape[1]) // 2, 56, WORD)

    roof = np.full((48, 48), G0)
    wolf_panel(roof, 0, 0, 48, 48, 11)
    fill, edge, line = cr.dusa_number(base, (28,), (13, 15), (14,), (12,))
    roof[fill | edge] = BLACK

    trunk = ground(80, 40, 40, 20, 44)
    m = hard(word, 58, 30)
    put(trunk, grown8(np.pad(m, 1)), 11, 5, BLACK)
    edged(trunk, m, 11, 5, WHITE, BLACK)
    low = m.copy()
    low[:20] = False
    low[20] &= np.arange(m.shape[1]) % 2 == 0     # a checkered row where the light turns
    put(trunk, low, 11, 5, GREY)

    door = np.zeros((40, 48), int)
    wolf_panel(door, 0, 0, 48, 40, 9)
    parts = zip(cr.dusa_number(base, (37, 38), (8, 9), (10, 11), (0,)), cr.dusa_number(base, (39,), (2,), (3,), (1,)))
    fill, edge, line = (np.concatenate(p, 0) for p in parts)
    door[fill | edge] = BLACK
    door_on = rounded((40, 48), 0, 0, 48, 40, 9)

    sides = []
    for flip in (False, True):
        cv = side_ground(flip)
        cv[1] = cv[3:5] = STRIPE                    # CCE's pinstripe and its heavier twin
        m = hard(word, 36, 15)
        x = 24 if flip else 76
        put(cv, grown8(grown8(np.pad(m, 2))), x - 2, 3, np.where(np.arange(19)[:, None] < 9, G0, G1) * np.ones((1, 40), int))
        edged(cv, m, x, 5, SIDE_WORD, BLACK)
        sides.append(cv)

    tail = tail_ground()
    tail[3:5, 6:90] = STRIPE
    m = hard(word, 30, 13)
    edged(tail, m, 33, 9, SIDE_WORD, BLACK)
    for x in (12, 68):
        tail[14:16, x:x + 16] = STRIPE
        tail[17, x:x + 16] = STRIPE
    return hood, roof, trunk, (door, door_on), sides, tail


# ---------------------------------------------------------------- the Magic

def stars(cv, cx, cy, r):
    """CCE's three stars, red, orange, yellow, each smaller one to the right and in front."""
    for dx, dy, s, role in ((0, 0, 1.0, C1), (0.40, 0.21, 0.80, C2), (0.76, 0.45, 0.56, C3)):
        edged(cv, star(cv.shape, cx + dx * r, cy + dy * r, r * s, -3), 0, 0, role, BLACK)


def magic_maps(src, base):
    word = magic_word(src)
    hood = ground(72, 72, 36, 34, 42)
    hood[69:] = G2
    hood[71:] = G3
    stars(hood, 28, 28, 24.5)
    m = hard(word, 62, 18, 0.36)
    edged(hood, m, 5, 48, BLACK, WHITE)

    roof = ground(48, 48, 24, 24, 34)
    roof[:, :4] = roof[:, 44:] = G0
    trunk = ground(80, 40, 40, 20, 44)
    m = hard(word, 68, 25, 0.4)
    edged(trunk, m, 6, 8, BLACK, WHITE, 2)

    door, door_on = np.zeros((40, 48), int), np.zeros((40, 48), bool)
    for cv, (w, h, s, y) in ((roof, (18, 34, 7, 7)), (door, (17, 28, 6.2, 6))):
        fill, left = cr.number_map('33', w, h, s, 4)
        x = (48 - fill.shape[1]) // 2
        edged(cv, fill, x, y, NUM, NUM_LINE, 2)
        put(cv, left, x, y, NUM_EDGE)
        if cv is door:
            put(door_on, grown(grown8(np.pad(fill, 3))), x - 3, y - 3, True)

    sides = []
    for flip in (False, True):
        cv = side_ground(flip)
        for k, role in enumerate((C3, C2, C1)):      # CCE's three stripes, climbing to the tail
            for q in range(136):
                along = 135 - q if flip else q
                yy = 13 + 3 * k - round(min(along, 96) * 0.115)
                cv[yy:yy + 2, q] = role
        m = hard(word, 46, 14, 0.3)
        x = 16 if flip else 76
        put(cv, grown(grown8(np.pad(m, 3))), x - 3, 3, BLACK)
        put(cv, m, x, 6, WHITE)
        sides.append(cv)

    tail = tail_ground()
    for k, role in enumerate((C3, C2, C1)):
        tail[1 + 2 * k:2 + 2 * k, 4:92] = role
    m = hard(word, 46, 13, 0.3)
    put(tail, m, 25, 10, WHITE)
    for x in (13, 83):
        edged(tail, star(tail.shape, x, 16, 6), 0, 0, C3, BLACK)
    return hood, roof, trunk, (door, door_on), sides, tail


def side_ground(flip):
    cv = np.full((24, 136), G0)
    cv[12:, :72] = G1 if flip else G0
    cv[12:, 72:] = G0 if flip else G1
    return cv


def tail_ground():
    cv = np.full((24, 96), G3)
    cv[:, :4] = cv[:, 92:] = G2
    return cv


# ---------------------------------------------------------------- colours

class Livery:
    """top, sides: (light, dark) of the ground there; own: the car's colours C1-C5; net; number: its fill, dark
    edge and outline; word: the hood lettering's light and low part; crest: the version 1 car and its livery
    whose trunk this one wears; sponsor: or its trunk's own (Sponsor, lettering ramp, banner)."""
    def __init__(self, top, sides, own, net, number=None, word=('#ffffff', '#c8c8d0'), side_word='#ffffff',
                 stripe='#ffffff', crest=None, sponsor=None):
        self.top, self.sides = [[rgb(v) for v in p] for p in (top, sides)]
        self.own, self.net, self.crest = [rgb(v) for v in own], rgb(net), crest
        self.sponsor = sponsor
        self.named = [rgb(v) for v in (*(number or ('#e00018', '#980010', '#ffffff')), *word, side_word, stripe)]

    def table(self, ground, light=1.0, white='#ffffff'):
        a, b = ground
        g = [a, a * 0.72 + b * 0.28, a * 0.4 + b * 0.6, b]
        own = self.own + [self.own[-1]] * (5 - len(self.own))
        return np.array([np.zeros(3), *g, rgb(white) * light, rgb('#c8c8d0') * light, *[v * light for v in own + self.named]])


def hexed(v):
    return '#%02x%02x%02x' % tuple(int(round(x * 255)) for x in v)


def scheme_of(c):
    def ramp(p):
        return tuple(p[1] * 0.6), tuple(p[0]), tuple(np.clip(p[0] * 1.1 + 0.04, 0, 1))
    return lv.Scheme(ramp(c.sides), ramp(c.top), cr.GREYS, tuple(c.net))


def paint(car, src):
    title, maps, colours = car
    base = lv.dusa_pixels(src.texpl)
    hood, roof, trunk, (door, door_on), sides, tail = maps(src, base)
    arts, tables = [], []
    for c in colours:
        top, side = c.table(c.top), c.table(c.sides, 0.95)
        side[G1] = c.sides[0] * 0.62 + c.sides[1] * 0.05
        out = dict(zip((25, 26, 27), lv.split_cols(top[hood], (24,) * 3)))
        out[28], out[29] = top[roof], top[trunk]
        if c.crest:
            v1, look = c.crest
            out[29] = look.top_roles(gold=look.script)[cr.trunk_map(v1)]
        if c.sponsor:
            who, gold, banner = c.sponsor
            look = cr.Colours(hexed(c.top[0]), hexed(c.top[1]), '#000000', gold, gold, banner, gold[:2], '#000000')
            out[29] = look.top_roles()[cr.trunk_map(who)]
        d = np.concatenate([lv.recoloured(src.texpl, base, t, scheme_of(c)) for t in (37, 38, 39)], 0)
        d[:] = d[:, :1]
        light = np.where(np.arange(40) < 12, 0.95, np.where(np.arange(40) < 24, 0.8, 0.66))[:, None, None]
        d = np.where(door_on[..., None], c.table(c.sides)[door] * light, d)
        out.update(zip((37, 38, 39), lv.split_rows(d, (12, 12, 16))))
        left, right = side[sides[0]], side[sides[1]]
        out[46], out[47], out[48], out[49] = left[:16, :40], left[:16, 40:64], left[:12, 64:], left[12:, 72:]
        out[42], out[41], out[40], out[43] = right[:12, :72], right[:16, 72:96], right[:16, 96:], right[12:, :64]
        plate = c.table((c.sides[0] * 0.3, c.sides[0] * 0.0), 0.9)
        plate[G2], plate[G3] = c.sides[0] * 0.35, c.sides[0] * 0.10
        t = plate[tail]
        out[30], out[31] = t[:8], t[8:]
        arts.append(out)
        tables.append(cr.tables_of(c, src, base, scheme_of(c)))
    return lv.assemble(title, src.texpl, tables, arts)


GLOW = ['#e01020', '#ff7850', '#ffd0b8']
STARS = ['#e00018', '#ff8820', '#ffe000', '#980010']
CARS = {
    6: ("Magic '95", magic_maps, [Livery(('#20b020', '#085808'), ('#202024', '#000000'), STARS, '#e00018'),
                                  Livery(('#2848e8', '#101870'), ('#202024', '#000000'), STARS, '#ff8820')]),
    7: ("Wolf '95", wolf_maps, [Livery(('#e81020', '#780008'), ('#f4f4f4', '#808088'), GLOW, '#e81020', side_word='#e01020', stripe='#e01020'),
                                Livery(('#26262a', '#000000'), ('#f4f4f4', '#808088'), GLOW, '#e81020', side_word='#e01020', stripe='#e01020')]),
}

PURPLE, GREEN = ('#5818b8', '#180438'), ('#10a830', '#043010')
(WOLF_AT, WOLF_MT), (MAGIC_AT, MAGIC_MT) = cr.WOLF.colours, cr.MAGIC.colours
MIXED = {
    6: ("Magic '95", magic_maps, [
        Livery(('#8020e0', '#380878'), GREEN, STARS, '#ff60d0', ('#ffe020', '#d08000', '#000000'),
               crest=(cr.MAGIC, MAGIC_AT)),
        Livery(('#ff9010', '#b04800'), GREEN, ['#8020e0', '#e00018', '#ffe000'], '#ffe020',
               ('#ffffff', '#8890b0', '#000000'), crest=(cr.MAGIC, MAGIC_MT))]),
    7: ("Wolf '95", wolf_maps, [
        Livery(('#f01818', '#780010'), PURPLE, GLOW, '#ffe020', word=('#ffffff', '#90d8ff'), side_word='#c8f0ff',
               stripe='#ffd020', crest=(cr.WOLF, WOLF_AT)),
        Livery(('#d8e0f0', '#7888b0'), PURPLE, ['#f07800', '#ffd020', '#fff4a0'], '#ffffff',
               word=('#f01818', '#980010'), side_word='#ff3828', stripe='#ffd020', crest=(cr.WOLF, WOLF_MT))]),
}
