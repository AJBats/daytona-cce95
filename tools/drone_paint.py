"""Paint CCE's computer's cars as DUSA's: the same models, polygon for polygon, in DUSA's 39 paint jobs.

usage: drone_paint.py <extracted dusa> <extracted cce> <out dir>
  Writes DUCAR39, DUCAR19 and DUCAR29 (.MDL and .TEX) beside CCE's EMCAR39, 19 and 29 in <out dir>/DAYTONA, and lists
  them in PATCHED.txt. src/race/draw/load_ai_cars.s loads them instead of CCE's when SHARED_DRONES says so
  (docs/liveries.md, "The computer's cars").

DUSA's paint is read from the player's own disc: APROG.BIN lists each drone's textures (NEW, ALIAS below), POLYGON.BIN has
the car they are drawn on, TEX_C0 to 2 and TEX_PL the pictures. A course has as many drones in DUSA as in CCE.

DUSA's near drone is flattened into five straight-on views, each pixel knowing its texture and place there (views). Each
corner of CCE's models has its place in them (TOP, SIDE, ENDS), and a CCE picture is what VDP1 would stretch over that
quad, turned into 16 colours. The models' corners, polygons and drawing modes stay, so a race draws the same shapes.
Three things differ from CCE's files: the pictures of the hood, deck, roof, windows, doors and rear quarters are each
car's own; the right side's door is turned round, for its number to read the right way (CCE's own reads mirrored); and the
rear quarters and windows have a picture for each side.
"""
import collections
import os
import struct
import sys

import numpy as np

import car_convert
import car_sheet
import rebake
from dusa_lzss import decompress

BASE = 0x06003000                                   # APROG.BIN
# A course's list in APROG.BIN, a drone a record: {new textures, aliases, how many of each}. CCE's file, and DUSA's course.
COURSES = {'39': (0, 0x06054380), '19': (1, 0x06056940), '29': (2, 0x06060A48)}
# How far a file may outgrow CCE's: what a race leaves free after it, in the tightest case (docs/liveries.md).
ROOM = {'39': (12 * 1024, 12 * 1024), '19': (12 * 1024, 2 * 1024), '29': (12 * 1024, 12 * 1024)}
GLASS_TEXTURE = 10
GLASS = (3, 3, 4)
NEAR_95 = (0xB58, 101, 0x1014, 79)                  # DUSA's near drone in POLYGON.BIN
INSIDE_WHEEL_WELLS = 64                             # its faces from here on with texture 1
SCALE = 80                                          # the views' pixels a unit
# (axis across, axis down, its sign down, depth axis, its sign towards the viewer)
VIEWS = {'top': (0, 2, 1, 1, 1), 'left': (2, 1, -1, 0, -1), 'right': (2, 1, -1, 0, 1),
         'front': (0, 1, -1, 2, -1), 'back': (0, 1, -1, 2, 1)}

# Where each corner of CCE's drones lies on DUSA's: from above (half the width, z), from the side (z, y), from the ends (y).
TOP = {(0, -.91): (0, -.67), (.84, -.59): (.70, -.67), (.76, -1.85): (.72, -1.75), (0, -1.91): (0, -1.75),
       (.71, -2.34): (.69, -2.28), (0, -2.49): (0, -2.28), (0, -.20): (0, -.06), (.61, -.16): (.51, -.06),
       (0, .65): (0, .58), (.63, .65): (.53, .58), (0, 1.20): (0, 1.10), (.53, 1.14): (.48, 1.10),
       (0, 1.83): (0, 1.74), (.88, 1.60): (.62, 1.74), (0, 2.40): (0, 2.37), (.73, 2.39): (.56, 2.37),
       (.84, -.82): (.70, -.67), (.76, -2.04): (.70, -2.28), (.84, 1.73): (.62, 1.74), (.61, -.17): (.51, -.06),
       (.53, 1.12): (.48, 1.10)}
SIDE = {(-1.85, .78): (-1.85, .66), (-.59, .88): (-.49, .87), (-.60, .39): (-.49, .47), (-1.76, .40): (-1.77, .47),
        (.64, .86): (.76, .87), (1.60, .83): (1.60, .865), (1.72, .40): (1.75, .48), (2.39, .74): (2.36, .82),
        (2.51, .41): (2.36, .54), (.64, .38): (.76, .47), (-.57, .13): (-.47, .15), (-1.80, .14): (-1.78, .14),
        (.64, .13): (.74, .15), (1.72, .18): (1.75, .27), (2.40, .20): (2.36, .32), (-2.35, .14): (-2.35, .13),
        (-2.34, .47): (-2.33, .50), (-.16, 1.21): (-.02, 1.20), (.65, 1.20): (.72, 1.20), (1.14, 1.18): (1.10, 1.20),
        (-.83, .14): (-.70, .15), (-.82, .88): (-.60, .87), (1.73, .83): (1.60, .865), (1.73, .18): (1.75, .27),
        (1.14, 1.20): (1.10, 1.20), (-.16, 1.23): (-.02, 1.20), (-2.04, .69): (-2.05, .64)}
ENDS = {.74: .82, .77: .82, .41: .54, .20: .32, .47: .48, .44: .48, .14: .12, .69: .64}

# A model's faces: the view each is painted from, the 16 colours it shares, and its size where it isn't CCE's.
# The near model's faces 22-43 are 0-21's on the other side.
OTHER_SIDE = 22
NEAR = {0: ('left', 'frontside'), 1: ('left', 'quarter'), 2: ('left', 'frontside'), 3: ('left', 'frontside'),
        4: ('left', 'window'), 5: ('left', 'quarter'), 6: ('top', 'hood'), 7: ('top', 'roof'), 8: ('left', 'window'),
        10: ('left', 'door'), 11: ('front', 'frontside'), 12: ('top', 'roof'), 13: ('back', 'frontside'),
        14: ('left', 'frontside'), 15: ('left', 'frontside'), 17: ('top', 'tail', (16, 16)), 18: ('top', 'hood'),
        19: ('left', 'frontside'), 20: ('back', 'tail', (16, 16)), 21: ('left', 'door')}
OWN_SIDES = ('quarter', 'window')                   # painted for each side; other side pictures serve both
DOOR = (10, 21)                                     # one picture, the lower part after the upper
MID = {13: ('left', 'frontside', (8, 16)), 3: ('left', 'quarter', (8, 16)), 6: ('top', 'tail', (16, 8)),
       11: ('front', 'frontside', (8, 8)), 14: ('back', 'tail', (16, 8)), 2: ('top', 'hood', (16, 8)),
       12: ('left', 'window'), 4: ('right', 'window'), 7: ('top', 'roof', (16, 16))}
FAR = {2: ('left', 'frontside'), 5: ('top', 'roof')}
SAME = {1: {0: 13, 5: 3, 16: 14}, 2: {0: 2, 3: 2, 4: 2}}        # these faces take that one's picture
MID_DOORS = (8, 10)                                 # the near model's door, 10 turned round
FAR_SIDE = [(-.02, 1.2), (1.10, 1.2), (2.36, .13), (-2.35, .13)]   # the far model's side, a wedge
MODELS, WHEELS = 0x3F, (0xB4, 0xB5, 0xB6)           # symbols: three models a car, and the wheels
SAMPLE = 2                                          # every car's polygons have car 2's order


class Cce:
    """CCE's EMCARnn: its models, texture entries and pictures."""

    def __init__(self, folder, name):
        with open(os.path.join(folder, 'DAYTONA', f'EMCAR{name}.MDL'), 'rb') as f:
            self.mdl = f.read()
        with open(os.path.join(folder, 'DAYTONA', f'EMCAR{name}.TEX'), 'rb') as f:
            self.tex = f.read()
        self.at, self.tex_at = symbols(self.mdl), symbols(self.tex)
        table = self.at[0x3E]
        n = struct.unpack_from('>H', self.mdl, table)[0]
        self.entries = [struct.unpack_from('>4H', self.mdl, table + 8 + 8 * i) for i in range(n)]
        self.glass = (self.at[0x28] - table - 8) // 8

    def model(self, symbol):
        """Its corners, and its polygons as (attributes, texture word, corners, the record's bytes after the word)."""
        head = self.at[symbol]
        nv, npoly, verts, polys = struct.unpack_from('>HHii', self.mdl, head)
        points = np.array([struct.unpack_from('>3h', self.mdl, head + verts + 6 * i) for i in range(nv)], float) / 1024
        at, out = head + polys, []
        for _ in range(npoly):
            attr, word = struct.unpack_from('>HH', self.mdl, at)
            n = 3 if attr & 1 else 4
            corners = [v // 16 for v in struct.unpack_from(f'>{n}H', self.mdl, at + 4)]
            if n == 3:
                corners = [corners[c] for c in car_sheet.TRIANGLE[(attr >> 9) & 7]]
            out.append((attr, word, corners, self.mdl[at + 4:at + 4 + 2 * n]))
            at += 4 + 2 * n
        return points, out

    def size(self, entry):
        size = self.entries[entry][3]
        return (size >> 8) * 8, size & 255

    def pixels(self, entry):
        w, h = self.size(entry)
        return nibbles(self.tex[self.tex_at[0xBC] + 8 * self.entries[entry][2]:][:w * h // 2], w, h)


def symbols(data):
    n = struct.unpack_from('>I', data, len(data) - 4)[0]
    base = len(data) - 4 - 8 * n
    return {s: base + o for s, o in (struct.unpack_from('>Ii', data, base + 8 * i) for i in range(n))}


def nibbles(data, w, h):
    return np.array([v for b in data for v in (b >> 4, b & 15)]).reshape(h, w)


def textured(attr):
    return (attr >> 5) & 15 == 2


def flips(attr):
    return (attr >> 12) & 3                         # bit 0 across, bit 1 down


class Dusa:
    """A course's drones of DUSA in the order of their texture banks, and what one of them looks like from each view."""

    def __init__(self, folder, course, table, count):
        def read(name):
            with open(os.path.join(folder, name), 'rb') as f:
                return f.read()
        program, shared, own = read('APROG.BIN'), read('TEX_PL.BIN'), read(f'TEX_C{course}.BIN')
        sizes = {t: (o, w, h) for t, (o, w, h, _) in car_convert.TEXTURES.items() if t <= 10}
        sizes.update({7: (0x3027, 56, 56), 8: (0x325B, 56, 56), 9: (0x3433, 16, 8)})
        seen, unpacked, cars = {}, {}, []
        for car in range(count):
            new, alias, n_new, n_alias = struct.unpack_from('>IIHH', program, table + 12 * car - BASE)
            parts = {}
            for i in range(n_new):                  # NEW: id (bank * 64 + texture), size, colours, offset in TEX_Cn
                t, size, lut, _, at = struct.unpack_from('>HHHHI', program, new - BASE + 12 * i)
                seen[t] = ('own', at, (size >> 8) * 8, size & 255)
                parts[t] = seen[t], own, 10 * car + lut // 4
            for i in range(n_alias):                # ALIAS: id, the id whose picture it is, colours
                t, source, lut = struct.unpack_from('>HHH', program, alias - BASE + 6 * i)
                seen[t] = ('shared', *sizes[source]) if source in sizes else seen[source]
                parts[t] = (seen[t], own, 10 * car + lut // 4) if source > 12 else (seen[t], shared, lut // 4)
            textures = {}
            for t, (picture, colours, lut) in parts.items():
                if picture not in unpacked:
                    where, at, w, h = picture
                    data = decompress(own if where == 'own' else shared, at, w * h // 2)[0]
                    unpacked[picture] = nibbles(data[:w * h // 2], w, h)
                words = struct.unpack_from('>16H', colours, 32 * lut)
                textures[t % 64] = unpacked[picture], [(v & 31, v >> 5 & 31, v >> 10 & 31) for v in words], picture
            cars.append((next(iter(parts)) // 64, textures))
        self.cars = [textures for _, textures in sorted(cars, key=lambda c: c[0])]
        first = self.cars[0]
        self.start, self.width, n = np.zeros(64, int), np.ones(64, int), 0
        for t in sorted(first):
            self.start[t], self.width[t] = n, first[t][0].shape[1]
            n += first[t][0].size
        self.colours = np.zeros((count, n, 3))      # every pixel of every texture, a car a row
        for c, textures in enumerate(self.cars):
            for t, (px, words, _) in textures.items():
                paint = np.array([GLASS] * 16 if t == GLASS_TEXTURE else words, float)
                self.colours[c, self.start[t]:self.start[t] + px.size] = paint[px].reshape(-1, 3)
        model = rebake.model(read('POLYGON.BIN'), NEAR_95)
        self.views = {v: filled(view(v, model, first)) for v in VIEWS}

    def sample(self, name, quad, w, h, fine=6):
        """What VDP1 would show of view `name` stretched over quad: (cars, h, w, 3), and the share each texture has of it."""
        u, v = np.meshgrid((np.arange(w * fine) + .5) / (w * fine), (np.arange(h * fine) + .5) / (h * fine))
        p = stretch(np.array(quad, float), u, v)
        x = (p[..., 0] * SCALE + 3 * SCALE).astype(int).clip(0, 6 * SCALE - 1)
        y = (VIEWS[name][2] * p[..., 1] * SCALE + 3 * SCALE).astype(int).clip(0, 6 * SCALE - 1)
        t, tx, ty = np.moveaxis(self.views[name][y, x], -1, 0)
        c = self.colours[:, self.start[t] + ty * self.width[t] + tx]
        ids, n = np.unique(t, return_counts=True)
        return c.reshape(len(self.cars), h, fine, w, fine, 3).mean((2, 4)), dict(zip(ids.tolist(), n / n.sum()))


def stretch(q, u, v):
    return sum(k[..., None] * c for k, c in zip(((1 - u) * (1 - v), u * (1 - v), u * v, (1 - u) * v), q))


def view(name, model, textures):
    """The model seen straight on: per pixel the texture, x and y there; texture 0 where there is nothing."""
    across, down, sign, deep, near = VIEWS[name]
    size = 6 * SCALE
    out, depth = np.zeros((size * size, 3), int), np.full(size * size, -1e9)
    points, faces = model
    for k, (attr, t, idx) in enumerate(faces):
        c = points[list(idx)]
        normal = np.cross(c[2] - c[0], c[3] - c[1])
        length = np.linalg.norm(normal)
        if length < 1e-9 or abs(normal[deep]) / length < .15 or (k >= INSIDE_WHEEL_WELLS and t == 1):
            continue
        h, w = textures[t][0].shape
        if t == GLASS_TEXTURE:
            h = 40
        n = max(int(np.abs(c - np.roll(c, 1, 0)).max() * SCALE * 2.2), 4)
        u, v = (g.ravel() for g in np.meshgrid((np.arange(n) + .5) / n, (np.arange(n) + .5) / n))
        p = stretch(c, u, v)
        at = ((sign * p[:, down] * SCALE + size / 2).astype(int) * size + (p[:, across] * SCALE + size / 2).astype(int))
        z = p[:, deep] * near - (.01 if t == GLASS_TEXTURE else 0)
        tx = np.minimum(((1 - u if attr & 0x80 else u) * w).astype(int), w - 1)
        ty = np.minimum(((1 - v if attr & 0x40 else v) * h).astype(int), h - 1)
        order = np.argsort(z, kind='stable')
        last = np.full(size * size, -1)
        last[at[order]] = order                     # the nearest one a pixel
        q = last[last >= 0]
        q = q[z[q] > depth[at[q]]]
        depth[at[q]] = z[q]
        out[at[q]] = np.stack([np.full(len(q), t), tx[q], ty[q]], 1)
    return out.reshape(size, size, 3)


def filled(b):
    """Empty pixels take the nearest painted one: the wheel wells, and just outside the outline."""
    painted = b[..., 0] > 0
    for _ in range(30):
        for axis, step in ((0, 1), (0, -1), (1, 1), (1, -1)):
            new = ~painted & np.roll(painted, step, axis)
            b[new] = np.roll(b, step, axis)[new]
            painted = painted | new
    return b


def place(table, key):
    best = min(table, key=lambda q: abs(q[0] - key[0]) + abs(q[1] - key[1]))
    if abs(best[0] - key[0]) + abs(best[1] - key[1]) >= .06:
        sys.exit(f'error: drone_paint.py has no place for the corner {key}')
    return table[best]


def on_95(name, corner):
    x, y, z = corner
    if name == 'top':
        across, down = place(TOP, (abs(x), z))
        return np.sign(x) * across, down
    if name in ('left', 'right'):
        return place(SIDE, (z, y))
    return x * (.65 / .73 if name == 'back' else 1.), ENDS[min(ENDS, key=lambda q: abs(q - y))]


def quad_on_95(points, corners, name, flip):
    q = [on_95(name, points[c]) for c in corners]
    if flip & 1:
        q = [q[1], q[0], q[3], q[2]]
    if flip & 2:
        q = [q[3], q[2], q[1], q[0]]
    return q


def quantize(x, weight, k):
    """k colours for the rows of x, and which each takes: the farthest ones first, then k-means."""
    if len(x) <= k:
        return x, np.arange(len(x))
    pick = [int(np.argmax(weight))]
    far = ((x - x[pick[0]]) ** 2).sum(1)
    for _ in range(k - 1):
        pick.append(int(np.argmax(far * np.sqrt(weight))))
        far = np.minimum(far, ((x - x[pick[-1]]) ** 2).sum(1))
    c = x[pick].copy()
    for _ in range(12):
        nearest = ((x ** 2).sum(1)[:, None] + (c ** 2).sum(1)[None] - 2 * x @ c.T).argmin(1)
        for j in range(k):
            m = nearest == j
            if m.any():
                c[j] = (x[m] * weight[m, None]).sum(0) / weight[m].sum()
    return c, nearest


class Picture:
    """One face's paint for every car, with the 95 pictures it came from: cars with the same ones share the pixels."""

    def __init__(self, dusa, name, quad, group, size, clear):
        self.group, self.clear = group, clear
        self.w, self.h = size
        self.colours, share = dusa.sample(name, quad, *size)
        main = sorted(t for t, s in share.items() if t and s > .12)
        self.source = [tuple(c[t][2] for t in main) if group != 'frontside' else 0 for c in dusa.cars]


def paint(cce, dusa):
    """The pictures, and which face of each of the three models takes which, turned how: {face: (picture, flips)}."""
    pictures, use = [], [{}, {}, {}]

    def add(*a):
        pictures.append(Picture(dusa, *a))
        return len(pictures) - 1

    for lod, spec in enumerate((NEAR, MID, FAR)):
        points, faces = cce.model(MODELS + 3 * SAMPLE + lod)
        for face, (name, group, *size) in spec.items():
            attr, word, corners, _ = faces[face]
            entry, flip = word // 8, flips(attr)
            # a picture with see-through pixels keeps them: the wheel arches
            clear = None if size or cce.entries[entry][0] & 0x40 else cce.pixels(entry) == 0
            size = size[0] if size else cce.size(entry)
            quad = FAR_SIDE if (lod, face) == (2, 2) else quad_on_95(points, corners, name, flip)
            use[lod][face] = add(name, quad, group, size, clear), flip
            if lod:
                continue
            other = face + OTHER_SIDE
            attr, _, corners, _ = faces[other]
            flip = flips(attr)
            if name == 'left' and group not in OWN_SIDES:
                use[0][other] = use[0][face][0], flip ^ (group == 'door')
            else:
                name = {'left': 'right'}.get(name, name)
                use[0][other] = add(name, quad_on_95(points, corners, name, flip), group, size, clear), flip
        for face, same in SAME.get(lod, {}).items():
            use[lod][face] = use[lod][same][0], flips(faces[face][0])
        if lod == 1:
            for face, turn in zip(MID_DOORS, (0, 1)):
                use[1][face] = 'door', flips(faces[face][0]) ^ turn
    return pictures, use


def colours(pictures, cars):
    """{(picture, car): pixels} and {(group, car): 16 colour words}: a group's pictures share one table a car."""
    groups = collections.defaultdict(list)
    for k, p in enumerate(pictures):
        groups[p.group].append(k)
    pixels, tables = {}, {}
    for group, members in groups.items():
        alike = collections.defaultdict(list)
        for car in range(cars):
            alike[tuple(pictures[k].source[car] for k in members)].append(car)
        first = int(any(pictures[k].clear is not None for k in members))    # colour 0 is see-through
        for same in alike.values():
            x = np.concatenate([pictures[k].colours[same].transpose(1, 2, 0, 3).reshape(pictures[k].w * pictures[k].h, -1)
                                for k in members])
            hole = np.concatenate([np.zeros(pictures[k].w * pictures[k].h, bool) if pictures[k].clear is None
                                   else pictures[k].clear.ravel() for k in members])
            rows, which, count = np.unique(np.round(x[~hole], 1), axis=0, return_inverse=True, return_counts=True)
            c, nearest = quantize(rows, count.astype(float), 16 - first)
            index = np.zeros(len(x), int)
            index[~hole] = nearest[which.ravel()] + first
            at = 0
            for k in members:
                w, h = pictures[k].w, pictures[k].h
                for car in same:
                    pixels[k, car] = index[at:at + w * h].reshape(h, w)
                at += w * h
            for j, car in enumerate(same):
                words = [0] * first + [0x8000 | int(r) | int(g) << 5 | int(b) << 10
                                       for r, g, b in np.round(c[:, 3 * j:3 * j + 3]).clip(0, 31).astype(int)]
                tables[group, car] = tuple(words + [0x8000] * (16 - len(words)))
    return pixels, tables


def build(cce, dusa):
    """The two files, as CCE's are laid out: the models one after another, their symbols at the end."""
    cars = len(dusa.cars)
    pictures, use = paint(cce, dusa)
    pixels, tables = colours(pictures, cars)
    data, where, luts = bytearray(), {}, {}
    glass = cce.entries[cce.glass]
    entries = [(glass[0], 0, 0, glass[3])]          # the loader writes the glass's
    known = {}

    def packed(px):
        return bytes(int(a) << 4 | int(b) for a, b in px.reshape(-1, 2))

    def word(mode, table, picture, size, skip=0):
        """The texture word of an entry with these: the same one for the same."""
        if picture not in where:
            where[picture] = len(data) // 8
            data.extend(picture + bytes(-len(picture) % 8))
        e = mode, luts.setdefault(table, len(luts)) * 4, where[picture] + skip // 8, size
        if e not in known:
            known[e] = len(entries)
            entries.append(e)
        return 8 * known[e]

    def kept(attr, old):
        if not textured(attr):
            return old
        if old // 8 == cce.glass:
            return 0
        mode, lut, _, size = cce.entries[old // 8]
        return word(mode, struct.unpack_from('>16H', cce.tex, cce.tex_at[0xBB] + 8 * lut),
                    packed(cce.pixels(old // 8)), size)

    def painted(lod, face, car):
        k = use[lod][face][0]
        doors = [use[0][f][0] for f in DOOR]
        if k != 'door' and k not in doors:
            p = pictures[k]
            return word(0x14C8 if p.clear is None else 0x1488, tables[p.group, car], packed(pixels[k, car]), p.w // 8 << 8 | p.h)
        w, upper, lower = pictures[doors[0]].w, pictures[doors[0]].h, pictures[doors[1]].h
        whole = packed(np.concatenate([pixels[d, car] for d in doors]))
        h, skip = (upper + lower, 0) if k == 'door' else (upper, 0) if k == doors[0] else (lower, 0)
        if k == doors[1]:
            skip = w * upper // 2
        return word(0x14C8, tables['door', car], whole, w // 8 << 8 | h, skip)

    records = {}                                    # symbol -> (polygons, their bytes)
    shapes = [cce.model(MODELS + 3 * SAMPLE + lod)[1] for lod in range(3)]
    for car in range(cars):
        for lod, faces in enumerate(shapes):
            body = b''
            for f, (attr, old, _, rest) in enumerate(faces):
                if f in use[lod]:
                    attr, old = attr & ~0x3000 | use[lod][f][1] << 12, painted(lod, f, car)
                else:
                    old = kept(attr, old)
                body += struct.pack('>HH', attr, old) + rest
            records[MODELS + 3 * car + lod] = len(faces), body
    for s in WHEELS:
        faces = cce.model(s)[1]
        records[s] = len(faces), b''.join(struct.pack('>HH', a, kept(a, t)) + rest for a, t, _, rest in faces)

    mdl = bytearray(struct.pack('>4H', len(entries), 0, 0, 0) + b''.join(struct.pack('>4H', *e) for e in entries))
    at = {0x3E: 0, 0x28: 8}
    corners = {}
    for s, (n, body) in records.items():
        shape = s if s in WHEELS else MODELS + 3 * SAMPLE + (s - MODELS) % 3
        head = cce.at[shape]
        nv, _, verts = struct.unpack_from('>HHi', cce.mdl, head)
        if shape not in corners:                    # one list for all cars, as CCE has
            corners[shape] = len(mdl)
            mdl += cce.mdl[head + verts:head + verts + 6 * nv] + bytes(-6 * nv % 4)
        at[s] = len(mdl)
        mdl += struct.pack('>HHiii', nv, n, corners[shape] - at[s], 0x14, -at[s]) + cce.mdl[head + 16:head + 20] + body
        mdl += bytes(-len(mdl) % 4)
    colour = b''.join(struct.pack('>16H', *t) for t in luts)
    return closed(mdl, at, cce.mdl), closed(colour + bytes(data), {0xBB: 0, 0xBC: len(colour)}, cce.tex)


def closed(data, at, like):
    """data with its symbols after it, in the order CCE's file has them."""
    n = struct.unpack_from('>I', like, len(like) - 4)[0]
    order = [struct.unpack_from('>I', like, len(like) - 4 - 8 * n + 8 * i)[0] for i in range(n)]
    return bytes(data) + b''.join(struct.pack('>Ii', s, at[s] - len(data)) for s in order) + struct.pack('>I', n)


def main(dusa, cce, dst):
    names = []
    for name, (course, table) in COURSES.items():
        old = Cce(cce, name)
        new = build(old, Dusa(dusa, course, table, int(name)))
        for data, was, room, ext in zip(new, (old.mdl, old.tex), ROOM[name], ('MDL', 'TEX')):
            if len(data) > len(was) + room:
                sys.exit(f'error: DUCAR{name}.{ext} is {len(data)} bytes: more than {room} over EMCAR{name}.{ext}')
            names.append(f'DAYTONA/DUCAR{name}.{ext}')
            with open(os.path.join(dst, names[-1]), 'wb') as f:
                f.write(data)
        print(f'{name} drones in the paint of DUSA\'s course {course}: {len(new[0])} bytes of models (CCE {len(old.mdl)}), '
              f'{len(new[1])} of pictures ({len(old.tex)})')
    listing = os.path.join(dst, 'PATCHED.txt')
    with open(listing) as f:
        listed = set(f.read().split())
    with open(listing, 'w') as f:
        f.write('\n'.join(sorted(listed | set(names))) + '\n')


if __name__ == '__main__':
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
