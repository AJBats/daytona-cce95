"""DUSA's computer's cars for CCE's race: their own shape in no more polygons than CCE's, in their 39 paint jobs.

usage: drone_paint.py <extracted dusa> <extracted cce> <out dir>
  Writes DUCAR39, DUCAR19 and DUCAR29 (.MDL and .TEX) beside CCE's EMCAR39, 19 and 29 in <out dir>/DAYTONA, and lists
  them in PATCHED.txt. src/race/draw/load_ai_cars.s loads them instead of CCE's when SHARED_DRONES says so
  (docs/liveries.md, "The computer's cars").

DUSA's paint is read from the player's own disc: APROG.BIN lists each drone's textures (NEW, ALIAS below), POLYGON.BIN has
the car they are drawn on, TEX_C0 to 2 and TEX_PL the pictures. A course has as many drones in DUSA as in CCE.

The near car is DUSA's near drone in 50 polygons, as many as CCE's has, for DUSA's 79 (CORNERS, SIDE_FACES, MIDDLE_FACES).
Its wheel arches are see-through and dark parts of the sides' pictures, as in CCE's, where DUSA has polygons for their edges
and insides. CCE's two farther cars keep their polygons, with the corners moved to DUSA's outline (MID_AT, FAR_AT).

DUSA's near drone is flattened into five straight-on views, each pixel knowing its texture and place there (views). A
picture is what VDP1 would stretch over a polygon in the view it faces, turned into 16 colours.

The windows show DUSA's clouds, one picture for all cars, which the race scrolls car by car as it does CCE's (GLASS_ROWS).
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

# The near car's corners: half its width there, height, length. DUSA's, but for the roof's outer ones (WT, BT), which are
# 0.03 and 0.06 farther out: a strip each side then closes the roof, where DUSA has six polygons.
CORNERS = {
    'N1': (.69, .64, -2.28), 'N2': (.74, .48, -2.37), 'N3': (.74, .11, -2.37),      # the nose
    'W1': (.75, .68, -1.77), 'W2': (.88, .48, -1.77), 'W3': (.83, .11, -1.80),      # ahead of the front wheel
    'D1': (.76, .87, -.49), 'D2': (.88, .47, -.47), 'D3': (.81, .14, -.47),         # the door's front
    'R1': (.76, .87, .76), 'R2': (.88, .47, .76), 'R3': (.81, .14, .74),            # its back
    'Q1': (.64, .85, 1.72), 'Q2': (.74, .51, 1.77), 'Q3': (.68, .25, 1.79),         # behind the rear wheel
    'T1': (.56, .83, 2.38), 'T2': (.65, .54, 2.38), 'T3': (.61, .31, 2.38),         # the tail
    'HR': (.70, .87, -.67), 'HM': (.70, .75, -1.48),                                # the hood's back and its crease
    'WT': (.55, 1.22, -.14), 'RF': (.57, 1.22, .03), 'G1': (.57, 1.22, .62), 'G2': (.57, 1.22, .82),    # along the roof
    'RR': (.57, 1.22, .98), 'BT': (.53, 1.22, 1.18), 'IF': (.44, 1.28, .06), 'IR': (.44, 1.28, .98),
    'GB': (.76, .87, .55), 'PB': (.68, .85, 1.39), 'SP': (.56, .91, 2.46)}          # below the windows; the spoiler
CORNER_NAMES = list(CORNERS)
# The near car's faces: corners, the view it is painted from, the 16 colours it shares, the picture's size. Those of a
# side are the left one's; the right one has its own picture in OWN_SIDES, else the left's. GLASS_FACE: the clouds.
GLASS_FACE = 'glass'
SIDE_FACES = [
    ('W1 D1 D2 W2', 'left', 'frontside', (32, 14)), ('W2 D2 D3 W3', 'left', 'frontside', (32, 12)),
    ('N1 W1 W2 N2', 'left', 'frontside', (24, 8)), ('N2 W2 W3 N3', 'left', 'frontside', (24, 16)),
    ('D1 R1 R2 D2', 'left', 'door', (32, 14)), ('D2 R2 R3 D3', 'left', 'door', (32, 7)),
    ('R1 Q1 Q2 R2', 'left', 'quarter', (24, 13)), ('R2 Q2 Q3 R3', 'left', 'frontside', (24, 7)),
    ('Q1 T1 T2 Q2', 'left', 'quarter', (24, 13)), ('Q2 T2 T3 Q3', 'left', 'frontside', (16, 7)),
    ('WT RF D1 HR', 'left', 'window', (8, 8)), ('RF G1 GB D1', 'left', 'window', (32, 16)),
    ('G1 G2 R1 GB', 'left', 'window', (8, 8)), ('G2 RR PB R1', GLASS_FACE, None, None),
    ('RR BT Q1 PB', 'left', 'window', (8, 8)),
    ('N1 W1 D1 HR', 'top', 'hood', (8, 4)), ('WT BT IR IF', 'top', 'roof', (8, 4))]
CLEAR_WINDOW = 'RF G1 GB D1'                        # glass on the left; on the right the driver's net hangs in it
MIDDLE_FACES = [
    ('HR HM', 'top', 'hood', (32, 16)), ('HM N1', 'top', 'hood', (32, 16)), ('N1 N2', 'front', 'frontside', (32, 6)),
    ('N2 N3', 'front', 'frontside', (32, 14)), ('WT HR', GLASS_FACE, None, None), ('IR IF', 'top', 'roof', (32, 32)),
    ('IF WT', 'top', 'roof', (8, 4)), ('BT IR', 'top', 'roof', (8, 4)), ('Q1 BT', GLASS_FACE, None, None),
    ('T1 Q1', 'top', 'tail', (32, 12)), ('T2 T1', 'back', 'tail', (32, 12)), ('T3 T2', 'back', 'frontside', (32, 10)),
    ('T1 SP', 'spoiler', None, None)]
FLOOR_FACES = ['W3 N3', 'R3 W3', 'T3 R3']           # CCE's floor picture
SPOILER_LIKE = 'RR BT Q1 PB'                        # the spoiler has this one's picture, plain body paint
ARCHES = [[(-1.05, 0), (-1.05, .47), (-1.28, .72), (-1.53, .70), (-1.77, .48), (-1.80, 0)],
          [(1.01, 0), (1.02, .48), (1.19, .67), (1.56, .68), (1.77, .51), (1.79, 0)]]        # (z, y) round each wheel
WHEEL_AT, WHEEL_Y, WHEEL_R = (-1.4, 1.4), .35, .36  # the wheels CCE's race draws, seen through the sides
ARCH_DARK = 2.                                      # of 31: an arch where the wheel doesn't show
# How far in the wheels' models come, to stay inside DUSA's narrower sides: the rear pair, a front one.
WHEEL_NARROWER = {0xB4: .96, 0xB5: .80, 0xB6: .80}
OWN_SIDES = ('quarter', 'window')                   # painted for each side

# Where CCE's farther cars' corners go: (y, z) of the corner -> half the width, height, length. SAME_WITHIN: how near.
MID_AT = {(.74, 2.39): (.56, .82, 2.36), (.14, -.83): (.81, .15, -.70), (1.23, -.16): (.54, 1.20, -.02),
          (.88, -.82): (.76, .87, -.60), (.83, 1.73): (.64, .86, 1.60), (1.20, 1.14): (.54, 1.20, 1.10),
          (.69, -2.04): (.69, .64, -2.05), (.20, 2.40): (.61, .32, 2.36), (.18, 1.73): (.68, .27, 1.75),
          (.14, -2.35): (.74, .13, -2.35), (.88, 2.50): (.56, .91, 2.46)}
FAR_AT = {(1.24, -.17): (.57, 1.26, -.02), (1.21, 1.12): (.57, 1.26, 1.05), (.21, 2.55): (.70, .13, 2.38),
          (.14, -2.53): (.70, .13, -2.37)}
SAME_WITHIN = .03
# Their faces: the view, the colours, the size where it isn't CCE's.
MID = {13: ('left', 'frontside', (8, 16)), 3: ('left', 'quarter', (8, 16)), 6: ('top', 'tail', (16, 8)),
       11: ('front', 'frontside', (8, 8)), 14: ('back', 'tail', (16, 8)), 2: ('top', 'hood', (16, 8)),
       12: ('left', 'window'), 4: ('right', 'window'), 7: ('top', 'roof', (16, 16))}
FAR = {2: ('left', 'frontside'), 5: ('top', 'roof')}
SAME = {1: {0: 13, 5: 3, 16: 14}, 2: {0: 2, 3: 2, 4: 2}}        # these faces take that one's picture
MID_DOORS = (8, 10)                                 # the near model's door, 10 turned round

# The clouds: DUSA's 80 x 40 made 32 x 32, as CCE's glass is. The race shows 32 rows from one of 16 places, 2 rows
# apart, by how far the car has driven (draw_ai_car), so the first rows come again behind the last.
CLOUDS_95, CLOUDS_TABLE, CLOUDS_SIZE = 0x3457, 15, (80, 40)     # in TEX_PL.BIN
GLASS_SIDE, GLASS_ROWS = 32, 62

CCE_FLOOR = 45                                      # the face of CCE's near car that has its floor's picture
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


def inside(outline, x, y):
    r = np.zeros(x.shape, bool)
    for (x0, y0), (x1, y1) in zip(outline, outline[1:] + outline[:1]):
        if y0 != y1:
            r ^= ((y0 > y) != (y1 > y)) & (x < (x1 - x0) * (y - y0) / (y1 - y0) + x0)
    return r


def flat(points, corners, name, flip=0):
    """The corners as view `name` has them (across, height or length), in the order the picture's own corners take."""
    across, down = VIEWS[name][:2]
    q = [(points[c][across], points[c][down]) for c in corners]
    if flip & 1:
        q = [q[1], q[0], q[3], q[2]]
    if flip & 2:
        q = [q[3], q[2], q[1], q[0]]
    return q


def moved(points, places):
    out = []
    for x, y, z in points:
        key = min(places, key=lambda p: abs(p[0] - y) + abs(p[1] - z))
        if abs(key[0] - y) + abs(key[1] - z) > SAME_WITHIN:
            sys.exit(f'error: drone_paint.py has no place for the corner {x:.2f} {y:.2f} {z:.2f}')
        w, *rest = places[key]
        out.append((np.sign(x) * w, *rest))
    return np.array(out)


class Shapes:
    """The three models of a car and the wheels: symbol -> points, faces as Cce.model gives them. For the near one also
    each face's (view, colours, size, right side?), or GLASS_FACE, 'spoiler' or None (CCE's own picture)."""

    def __init__(self, cce):
        first = MODELS + 3 * SAMPLE
        self.models = {first: self.near(cce)}
        for lod, places in ((1, MID_AT), (2, FAR_AT)):
            points, faces = cce.model(first + lod)
            self.models[first + lod] = moved(points, places), faces
        for s in WHEELS:
            points, faces = cce.model(s)
            self.models[s] = points * [WHEEL_NARROWER[s], 1, 1], faces

    def near(self, cce):
        faces, self.near_faces, self.near_names = [], [], []
        _, old = cce.model(MODELS + 3 * SAMPLE)
        glass = next(f for f in old if textured(f[0]) and f[1] // 8 == cce.glass)
        floor = old[CCE_FLOOR]
        points = np.array([[side * w, y, z] for side in (-1, 1) for w, y, z in CORNERS.values()])

        def at(name, side):
            return CORNER_NAMES.index(name) + side * len(CORNER_NAMES)

        def add(attr, word, corners, spec, name):
            faces.append((attr, word, corners, struct.pack('>4H', *[16 * c for c in corners])))
            self.near_faces.append(spec)
            self.near_names.append(name)

        for name, view_, group, size in SIDE_FACES:
            q = name.split()
            for side in (0, 1):
                corners = [at(c, side) for c in (q if not side else (q[1], q[0], q[3], q[2]))]
                if view_ == GLASS_FACE or (name == CLEAR_WINDOW and not side):
                    # from its back edge on, so that the clouds run to the back
                    corners = corners[-1:] + corners[:-1] if side else corners[1:] + corners[:1]
                    add(glass[0] & ~0x3000, glass[1], corners, GLASS_FACE, name)
                else:
                    add(0x52, 0, corners, (view_, group, size, side), name)
        for name, view_, group, size in MIDDLE_FACES + [(q, None, None, None) for q in FLOOR_FACES]:
            up, down = name.split()
            corners = [at(up, 0), at(up, 1), at(down, 1), at(down, 0)]
            if view_ is None:
                add(*floor[:2], corners, None, name)
                continue
            q = points[corners]
            if np.cross(q[2] - q[0], q[3] - q[1]) @ (q.mean(0) - [0, .6, 0]) > 0:       # it would face inwards
                corners = [corners[1], corners[0], corners[3], corners[2]]
            if view_ == GLASS_FACE:
                add(glass[0] & ~0x3000, glass[1], corners, GLASS_FACE, name)
            elif view_ == 'spoiler':
                add(0x42, 0, corners, view_, name)                                      # seen from both sides
            else:
                add(0x52, 0, corners, (view_, group, size, 0), name)
        return points, faces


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
        # the sides' lower parts and the windows' frames are the same on every car but for their colours
        self.source = [0 if group in ('frontside', 'window') else tuple(c[t][2] for t in main) for c in dusa.cars]


def arches(quad, size):
    """Where a side's picture shows the wheel, and where it is the dark of an arch."""
    u, v = np.meshgrid((np.arange(size[0]) + .5) / size[0], (np.arange(size[1]) + .5) / size[1])
    z, y = np.moveaxis(stretch(np.array(quad), u, v), -1, 0)
    arch = np.logical_or.reduce([inside(a, z, y) for a in ARCHES])
    wheel = arch & np.logical_or.reduce([(z - w) ** 2 + (y - WHEEL_Y) ** 2 < WHEEL_R ** 2 for w in WHEEL_AT])
    return wheel, arch & ~wheel


def paint(cce, dusa, shapes):
    """The pictures, which face of each of the three models takes which, turned how: {face: (picture, flips)}, and the
    door's two pictures."""
    pictures, use, left, doors = [], [{}, {}, {}], {}, []

    def add(*a):
        pictures.append(Picture(dusa, *a))
        return len(pictures) - 1

    points, faces = shapes.models[MODELS + 3 * SAMPLE]
    spoiler = None
    for face, (spec, name) in enumerate(zip(shapes.near_faces, shapes.near_names)):
        if spec == 'spoiler':
            spoiler = face
        if spec is None or isinstance(spec, str):
            continue
        view_, group, size, right = spec
        if right and view_ == 'left' and group not in OWN_SIDES:
            use[0][face] = left[name], int(group != 'door')     # the number reads the right way on both sides
            continue
        view_ = 'right' if right and view_ == 'left' else view_
        quad = flat(points, faces[face][2], view_)
        wheel = dark = None
        if view_ in ('left', 'right') and group in ('frontside', 'quarter'):
            wheel, dark = arches(quad, size)
        use[0][face] = add(view_, quad, group, size, wheel if wheel is not None and wheel.any() else None), 0
        if dark is not None:
            pictures[-1].colours[:, dark] = ARCH_DARK
        if not right:
            left[name] = use[0][face][0]
            if group == 'door':
                doors.append(left[name])
    use[0][spoiler] = left[SPOILER_LIKE], 0

    for lod, spec in ((1, MID), (2, FAR)):
        points, faces = shapes.models[MODELS + 3 * SAMPLE + lod]
        for face, (name, group, *size) in spec.items():
            attr, word, corners, _ = faces[face]
            flip = flips(attr)
            size = size[0] if size else cce.size(word // 8)
            use[lod][face] = add(name, flat(points, corners, name, flip), group, size, None), flip
        for face, same in SAME[lod].items():
            use[lod][face] = use[lod][same][0], flips(faces[face][0])
    for face, turn in zip(MID_DOORS, (0, 1)):
        use[1][face] = 'door', flips(shapes.models[MODELS + 3 * SAMPLE + 1][1][face][0]) ^ turn
    return pictures, use, doors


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


def build(cce, dusa, clouds):
    """The two files, as CCE's are laid out: the models one after another, their symbols at the end."""
    cars = len(dusa.cars)
    shapes = Shapes(cce)
    pictures, use, doors = paint(cce, dusa, shapes)
    pixels, tables = colours(pictures, cars)
    data, where, luts = bytearray(), {}, {}
    table, picture = clouds
    luts[table], where[picture] = 0, 0
    data += picture + bytes(-len(picture) % 8)
    entries = [(0x1488, 0, 0, GLASS_SIDE // 8 << 8 | GLASS_SIDE)]       # the glass: load_ai_cars takes its place from here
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
    models = [shapes.models[MODELS + 3 * SAMPLE + lod][1] for lod in range(3)]
    for car in range(cars):
        for lod, faces in enumerate(models):
            body = b''
            for f, (attr, old, _, rest) in enumerate(faces):
                if f in use[lod]:
                    attr, old = attr & ~0x3000 | use[lod][f][1] << 12, painted(lod, f, car)
                else:
                    old = kept(attr, old)
                body += struct.pack('>HH', attr, old) + rest
            records[MODELS + 3 * car + lod] = len(faces), body
    for s in WHEELS:
        faces = shapes.models[s][1]
        records[s] = len(faces), b''.join(struct.pack('>HH', a, kept(a, t)) + rest for a, t, _, rest in faces)

    mdl = bytearray(struct.pack('>4H', len(entries), 0, 0, 0) + b''.join(struct.pack('>4H', *e) for e in entries))
    at = {0x3E: 0, 0x28: 8}
    corners = {}
    for s, (n, body) in records.items():
        shape = s if s in WHEELS else MODELS + 3 * SAMPLE + (s - MODELS) % 3
        head = cce.at[shape]
        points = np.round(shapes.models[shape][0] * 1024).astype(int)
        if shape not in corners:                    # one list for all cars, as CCE has
            corners[shape] = len(mdl)
            mdl += points.astype('>i2').tobytes() + bytes(-6 * len(points) % 4)
        at[s] = len(mdl)
        mdl += struct.pack('>HHiii', len(points), n, corners[shape] - at[s], 0x14, -at[s]) + cce.mdl[head + 16:head + 20] + body
        mdl += bytes(-len(mdl) % 4)
    colour = b''.join(struct.pack('>16H', *t) for t in luts)
    return closed(mdl, at, cce.mdl), closed(colour + bytes(data), {0xBB: 0, 0xBC: len(colour)}, cce.tex)


def cloud_strip(folder):
    """DUSA's window clouds as (their colour table, the picture's bytes): GLASS_ROWS rows of GLASS_SIDE."""
    with open(os.path.join(folder, 'TEX_PL.BIN'), 'rb') as f:
        shared = f.read()
    w, h = CLOUDS_SIZE
    words = struct.unpack_from('>16H', shared, 32 * CLOUDS_TABLE)
    px = nibbles(decompress(shared, CLOUDS_95, w * h // 2)[0][:w * h // 2], w, h)
    paint_ = np.array([(v & 31, v >> 5 & 31, v >> 10 & 31) for v in words], float)
    fine = 160 // w, 160 // h                       # both sizes divide 160
    big = paint_[px].repeat(fine[1], 0).repeat(fine[0], 1)
    small = big.reshape(GLASS_SIDE, 160 // GLASS_SIDE, GLASS_SIDE, 160 // GLASS_SIDE, 3).mean((1, 3))
    index = ((small[:, :, None] - paint_[None, None, 1:]) ** 2).sum(-1).argmin(-1) + 1      # colour 0 is see-through
    index = np.concatenate([index, index[:GLASS_ROWS - GLASS_SIDE]])
    return words, bytes(int(a) << 4 | int(b) for a, b in index.reshape(-1, 2))


def closed(data, at, like):
    """data with its symbols after it, in the order CCE's file has them."""
    n = struct.unpack_from('>I', like, len(like) - 4)[0]
    order = [struct.unpack_from('>I', like, len(like) - 4 - 8 * n + 8 * i)[0] for i in range(n)]
    return bytes(data) + b''.join(struct.pack('>Ii', s, at[s] - len(data)) for s in order) + struct.pack('>I', n)


def main(dusa, cce, dst):
    names = []
    for name, (course, table) in COURSES.items():
        old = Cce(cce, name)
        new = build(old, Dusa(dusa, course, table, int(name)), cloud_strip(dusa))
        for data, was, room, ext in zip(new, (old.mdl, old.tex), ROOM[name], ('MDL', 'TEX')):
            if len(data) > len(was) + room:
                sys.exit(f'error: DUCAR{name}.{ext} is {len(data)} bytes: more than {room} over EMCAR{name}.{ext}')
            names.append(f'DAYTONA/DUCAR{name}.{ext}')
            with open(os.path.join(dst, names[-1]), 'wb') as f:
                f.write(data)
        print(f'{name} drones of DUSA\'s course {course}: {len(new[0])} bytes of models (CCE {len(old.mdl)}), '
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
