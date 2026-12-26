"""The art of the cars on DUSA's body for car select, apart from the code that shows it: the renders of
the body in both liveries, and the pictures made from them. tools/car_pictures.py puts them in the
screen files with its code, tools/name_art.py makes the name entry's and the result's from the same renderer.

usage: car_art.py <dusa extracted dir> <cce extracted dir> <art dir>
  Writes PICS95.BIN, and the Gallop's picture in CCE's colours as gallop.chars, .map and .remap.

Drawing takes minutes, so make disc runs it through tools/cached.py, which keeps what it made. Nothing here
may import a program's addresses (main_syms.py and the like) or read its source: the pictures would be
drawn again after every change to the code.
"""
import math
import os
import struct
import sys

import numpy as np
from PIL import Image, ImageFilter

sys.path.insert(0, os.path.dirname(__file__))
import car_convert as cc  # noqa: E402
import jobs  # noqa: E402
import liveries  # noqa: E402
from dusa_lzss import decompress  # noqa: E402

LOADED_AT = 0x250000
PALETTE = 0x71BEA
HALO = range(2, 15)                     # palette ramp from the screen's background to black
COLS, ROWS = 13, 27
W, H, SS = 8 * COLS, 8 * ROWS, 4        # picture size and supersampling
# the secret car's picture's place: chars, then the code and remap, then
# the map where its map was (nothing reads its header now)
CHARS_AT, CODE_AT, MAP_AT = 0x2B521E, 0x2BA000, 0x2BA7A4
SLOT_END = MAP_AT + 2 * COLS * ROWS
MAX_CHARS = (CODE_AT - CHARS_AT) // 64
# the '95 cars' pictures, loaded with each car-select screen into work RAM
# that is free in the menus (src/menu, car_pictures)
PICS_AT, PICS_END, PICS_TAG = 0x060B0000, 0x060ED000, 0x50494353   # 'PICS'
GALLOP_RECORD = 8                       # the pictures file's record of DUSA's own livery

CAMERA = (14.0, 0.15)                   # distance above the car, lean toward the rear
CAR_ROWS, CAR_X = (15, 204), 50         # where CCE's pictures put the car: its rows, its middle
SHADOW = (2, 2)                         # the halo's offset, down and right, as CCE's
# Lit as CCE's pictures are, from the front left (the picture's top left)
# and above, with a highlight; a car's x is the picture's right to left.
LIGHT = (0.5, 1.0, -0.6)
AMBIENT, DIFFUSE, SPECULAR, SHINE = 0.42, 0.6, 0.7, 60
FACING = 0.25                           # how much a surface seen edge-on darkens
CREASE = math.radians(65)               # faces meeting at less than this share their corners' normals
GLASS_FRONT, GLASS_BACK, GLASS_DARK = 0.6, 0.2, 0.04
GLASS_TINT, GLASS_SHINE = (0.95, 0.97, 1.0), 0.8
DITHER = 0.6
ART_SCALE = 4                           # the '95 cars' art drawn this many times finer for their pictures

def rgb(c):
    return np.array([c & 31, (c >> 5) & 31, (c >> 10) & 31], float) / 31


def textures(texpl, manual):
    """Texture id -> (colours, pixels) for the automatic or manual livery."""
    def table(n):
        off = 0x100 + 32 * (n - 2) if manual and 2 <= n <= 7 else 32 * n
        return [rgb(struct.unpack_from('>H', texpl, off + 2 * i)[0]) for i in range(16)]
    out = {}
    for tid, (off, w, h, tn) in cc.TEXTURES.items():
        n = 80 * 80 // 2 if tid == cc.WINDOW_TEX else w * h // 2
        data, _ = decompress(texpl, off, n)
        px = np.array([v for b in data[:w * h // 2] for v in (b >> 4, b & 15)]).reshape(h, w)
        out[tid] = (np.array(table(tn))[px], px)
    return out


def paint_textures(paint, manual, art=None):
    """A paint's textures (tools/liveries.py) as textures() gives DUSA's;
    with art (texture id -> colours), those textures drawn ART_SCALE times
    finer than the game's, as the picture is drawn bigger than the car is
    in a race."""
    tex = {tid: (paint.rgb(tid, manual), paint.pixels[tid]) for tid in cc.TEXTURES}
    for tid, colours in (art or {}).items():
        tex[tid] = (colours, liveries.upscaled(paint.pixels[tid], ART_SCALE)[:colours.shape[0]])
    return tex


def corner_normals(verts, faces):
    """Each face's four corner normals (outward), smoothed over the faces
    that meet at a corner's place within CREASE of the face's own."""
    flat = []
    for normal, _, _, idx in faces:
        a, b, c, d = (verts[k] for k in idx)
        area = np.linalg.norm(np.cross(c - a, d - b)) / 2
        flat.append((-normal / (np.linalg.norm(normal) or 1), area))   # DUSA's normals point in
    at = {}
    for i, (_, _, _, idx) in enumerate(faces):
        for k in set(idx):
            at.setdefault(tuple(np.round(verts[k], 3)), []).append(i)
    out = []
    for i, (_, _, _, idx) in enumerate(faces):
        own = flat[i][0]
        corners = []
        for k in idx:
            s = sum(flat[j][0] * flat[j][1] for j in at[tuple(np.round(verts[k], 3))]
                    if flat[j][0] @ own > math.cos(CREASE))
            corners.append(s / (np.linalg.norm(s) or 1))
        out.append(corners)
    return out


def shade(nrm, light, half, eye):
    """Diffuse and specular light for unit normals nrm (..., 3), the sides
    the camera sees edge-on darker, as on CCE's pictures."""
    diffuse = np.clip(nrm @ light, 0, None)
    specular = np.clip(nrm @ half, 0, None) ** SHINE
    facing = 1 - FACING * (1 - np.clip(nrm @ eye, 0, 1))
    return (AMBIENT + DIFFUSE * diffuse) * facing, SPECULAR * specular


def glass_tone(p, outward):
    """The windows as CCE's pictures draw them: the windscreen light grey at
    its front edge, dark at the roof; the back and side windows dark."""
    y = p[..., 1]
    t = (y - y.min()) / ((y.max() - y.min()) or 1)
    if outward[2] < -0.3:                   # windscreen: its front edge is its low edge
        return GLASS_FRONT * (1 - t) ** 1.5 + GLASS_DARK
    if outward[2] > 0.3:                    # back window: a little light at the roof
        return GLASS_BACK * t + GLASS_DARK
    return np.full_like(y, GLASS_DARK)


def render(poly, texes, size=(W, H), rows=CAR_ROWS, mid=CAR_X, width=None):
    """The car with textures (texture id -> (colours, pixels)), of each of texes, at SS
    times a picture of size (w, h), nose up, the car over rows (or shorter,
    centred on them, to be at most width wide) and centred on column mid
    (car select's by default): ([colour for each of texes], coverage). The texes
    are one car's liveries: the same pixels, other colours. Shaded
    smooth, as CCE's pictures are: normals interpolated across each face
    from its corners (corner_normals), lit from the front left and above
    with a highlight."""
    vo, nv, fo, nf = cc.BODY
    verts = np.array([struct.unpack_from('>iii', poly, vo + 12 * i) for i in range(nv)], float) / 65536
    faces = []
    for i in range(nf):
        f = struct.unpack_from('>iiiHHHHHH', poly, fo + 24 * i)
        faces.append((np.array(f[:3], float), f[3], f[4], f[5:9]))
    normals = corner_normals(verts, faces)
    sw, sh = size[0] * SS, size[1] * SS
    imgs = [np.zeros((sh, sw, 3)) for _ in texes]
    depth_buf = np.full((sh, sw), np.inf)
    cover = np.zeros((sh, sw))
    dist, lean = CAMERA
    light = np.array(LIGHT) / np.linalg.norm(LIGHT)
    eye = np.array([0.0, math.cos(lean), math.sin(lean)])
    half = (light + eye) / np.linalg.norm(light + eye)

    def view(p):
        # model y up, nose at -z; the camera above, leaning back by `lean`
        x, y, z = p[..., 0], p[..., 1], p[..., 2]
        zt = z * math.cos(lean) - y * math.sin(lean)
        d = dist - (z * math.sin(lean) + y * math.cos(lean))
        return -x / d, zt / d, d

    # scaled and placed so the car spans rows, centred on mid
    vx, vy, _ = view(verts)
    scale = (rows[1] - rows[0]) * SS / (vy.max() - vy.min())
    if width:
        scale = min(scale, width * SS / (vx.max() - vx.min()))
    ox = mid * SS - scale * (vx.max() + vx.min()) / 2
    oy = (rows[0] + rows[1]) / 2 * SS - scale * (vy.max() + vy.min()) / 2

    def project(p):
        x, y, d = view(p)
        return ox + scale * x, oy + scale * y, d

    across, down = np.arange(sw) + 0.5, np.arange(sh)[:, None] + 0.5     # the pixels' middles
    n = 16                                  # each face split n x n
    uu, vv = np.meshgrid(np.linspace(0, 1, n + 1), np.linspace(0, 1, n + 1))
    def bilinear(a, b, c, d):
        return (a * ((1 - uu) * (1 - vv))[..., None] + b * (uu * (1 - vv))[..., None]
                + c * (uu * vv)[..., None] + d * ((1 - uu) * vv)[..., None])

    for i, (normal, attr, tid, idx) in enumerate(faces):
        glass = tid == cc.WINDOW_TEX
        rows_used = 40 if glass else None
        cols, px = [tex[tid][0][:rows_used] for tex in texes], texes[0][tid][1][:rows_used]
        assert all(np.array_equal(tex[tid][1][:rows_used], px) for tex in texes)
        th, tw = px.shape
        p = bilinear(*(verts[k] for k in idx))
        nrm = bilinear(*normals[i])
        tone = glass_tone(p, -normal / np.linalg.norm(normal)) if glass else None
        sx, sy, sz = project(p)
        for j in range(n):
            for k in range(n):
                for tri in (((j, k), (j, k + 1), (j + 1, k + 1)), ((j, k), (j + 1, k + 1), (j + 1, k))):
                    (xa, xb, xc), (ya, yb, yc) = ([q[t] for t in tri] for q in (sx, sy))
                    x0, x1 = max(0, math.floor(min(xa, xb, xc))), min(sw - 1, math.ceil(max(xa, xb, xc)))
                    y0, y1 = max(0, math.floor(min(ya, yb, yc))), min(sh - 1, math.ceil(max(ya, yb, yc)))
                    det = (xb - xa) * (yc - ya) - (xc - xa) * (yb - ya)
                    if x1 < x0 or y1 < y0 or abs(det) < 1e-9:
                        continue
                    gx, gy = across[x0:x1 + 1], down[y0:y1 + 1]
                    l1 = ((gx - xa) * (yc - ya) - (xc - xa) * (gy - ya)) / det
                    l2 = ((xb - xa) * (gy - ya) - (gx - xa) * (yb - ya)) / det
                    l0 = 1 - l1 - l2
                    # only the pixels inside, from here on
                    py, pxl = np.nonzero((l0 >= -1e-6) & (l1 >= -1e-6) & (l2 >= -1e-6))
                    if not len(py):
                        continue
                    l0, l1, l2 = l0[py, pxl], l1[py, pxl], l2[py, pxl]
                    py, pxl = py + y0, pxl + x0
                    za, zb, zc = (sz[t] for t in tri)
                    z = l0 * za + l1 * zb + l2 * zc
                    (ua, ub, uc), (va, vb, vc) = ([q[t] for t in tri] for q in (uu, vv))
                    u = l0 * ua + l1 * ub + l2 * uc
                    v = l0 * va + l1 * vb + l2 * vc
                    if attr & 0x80:             # DUSA's flips: 0x80 horizontal, 0x40 vertical
                        u = 1 - u
                    if attr & 0x40:
                        v = 1 - v
                    tx = np.clip((u * tw).astype(int), 0, tw - 1)
                    ty = np.clip((v * th).astype(int), 0, th - 1)
                    m = z < depth_buf[py, pxl]
                    if attr & 0x10:             # transparent: colour 0 not drawn
                        m &= px[ty, tx] != 0
                    if not m.any():
                        continue
                    if not m.all():
                        l0, l1, l2, z, tx, ty, py, pxl = (q[m] for q in (l0, l1, l2, z, tx, ty, py, pxl))
                    depth_buf[py, pxl] = z
                    na, nb, nc = (nrm[t] for t in tri)
                    nn = l0[:, None] * na + l1[:, None] * nb + l2[:, None] * nc
                    nn /= np.linalg.norm(nn, axis=-1, keepdims=True) + 1e-9
                    diffuse, specular = shade(nn, light, half, eye)
                    cover[py, pxl] = 1
                    if glass:
                        ta, tb, tc = (tone[t] for t in tri)
                        base = (l0 * ta + l1 * tb + l2 * tc)[:, None] * np.array(GLASS_TINT)
                        colour = base + GLASS_SHINE * specular[:, None]
                    for img, col in zip(imgs, cols):
                        img[py, pxl] = colour if glass else col[ty, tx] * diffuse[:, None] + specular[:, None]
    return imgs, cover


def finish(img, cover, pal):
    """Down to the picture's size: (colour over the halo, car drawn, halo index)."""
    c = img.reshape(H, SS, W, SS, 3).mean(axis=(1, 3))
    a = cover.reshape(H, SS, W, SS).mean(axis=(1, 3))
    dy, dx = SHADOW
    shadow = np.zeros_like(a)
    shadow[dy:, dx:] = a[:H - dy, :W - dx]
    blur = Image.fromarray((shadow * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(6))
    shade = np.clip(np.asarray(blur, float) / 255 * 2.2, 0, 1)
    halo = np.where(shade > 0.08, HALO[0] + np.round(shade * (len(HALO) - 1)).astype(int), 0)
    return c + pal[halo] * (1 - a[..., None]), a > 0.02, halo


def quantize(at, mt, car, halo, pal, iterations=8):
    """One index picture and a remap: the automatic picture's indices, and
    for each the manual livery's (k-means over the pairs, the automatic
    colours fixed to the palette, then error diffusion on both). Around the
    car, the halo's own ramp index; on it, any colour but the ramp's, which
    each car-select screen sets to its own background (its darkest, black,
    is the same everywhere)."""
    usable = np.array([i for i in range(1, 256) if i not in HALO[:-1]])
    choices = pal[usable]
    remap = np.arange(256)

    def refit(idx):
        for i in usable:
            sel = (idx == i) & car
            if sel.any() and i != HALO[-1]:
                remap[i] = usable[int(np.argmin(((choices - mt[sel].mean(0)) ** 2).sum(1)))]

    refit(usable[np.argmin(((at[..., None, :] - choices) ** 2).sum(-1), axis=-1)])
    for it in range(iterations + 1):
        last = it == iterations
        wa, wm = at.copy(), mt.copy()
        idx = np.where(car, 0, halo)
        paired = pal[remap[usable]]
        for y in range(H):
            for x in range(W):
                if not car[y, x]:
                    continue
                k = int(np.argmin(((choices - wa[y, x]) ** 2).sum(1) + ((paired - wm[y, x]) ** 2).sum(1)))
                idx[y, x] = usable[k]
                if last:
                    ea, em = (wa[y, x] - choices[k]) * DITHER, (wm[y, x] - paired[k]) * DITHER
                    for dx, dy, f in ((1, 0, 7 / 16), (-1, 1, 3 / 16), (0, 1, 5 / 16), (1, 1, 1 / 16)):
                        if 0 <= x + dx < W and y + dy < H and car[y + dy, x + dx]:
                            wa[y + dy, x + dx] += ea * f
                            wm[y + dy, x + dx] += em * f
        if not last:
            refit(idx)
    return idx, remap


OWN = np.arange(15, 256)                 # the entries a picture's own colours take


def own_colours(at, mt, car, iterations=16, n=len(OWN)):
    """Colours of a picture's own for both liveries: an automatic and a
    manual colour for each of n entries (OWN's by default; k-means over the
    pairs of colours of the car's pixels), so one index picture serves
    both. -> (n, 6): each entry's automatic and manual colour, on the
    Saturn's 5 bits."""
    pts = np.clip(np.concatenate([at[car], mt[car]], 1), 0, 1)
    uniq = np.unique(np.round(pts * 31), axis=0) / 31
    rng = np.random.default_rng(0)
    c = uniq[rng.choice(len(uniq), min(n, len(uniq)), replace=False)]
    for _ in range(iterations):
        lab = np.argmin(((pts[:, None] - c[None]) ** 2).sum(-1), 1)
        for j in range(len(c)):
            if (lab == j).any():
                c[j] = pts[lab == j].mean(0)
    return np.round(c * 31) / 31


def diffuse(at, mt, car, halo, at_pal, mt_pal, usable):
    """The index picture for palettes at_pal and mt_pal (both liveries the
    same indices): error diffusion on both at once over entries usable;
    around the car, the halo's ramp."""
    idx = np.where(car, 0, halo)
    wa, wm = at.copy(), mt.copy()
    ca, cm = at_pal[usable], mt_pal[usable]
    h, w = car.shape
    for y in range(h):
        for x in range(w):
            if not car[y, x]:
                continue
            k = int(np.argmin(((ca - wa[y, x]) ** 2).sum(1) + ((cm - wm[y, x]) ** 2).sum(1)))
            idx[y, x] = usable[k]
            ea, em = (wa[y, x] - ca[k]) * DITHER, (wm[y, x] - cm[k]) * DITHER
            for dx, dy, f in ((1, 0, 7 / 16), (-1, 1, 3 / 16), (0, 1, 5 / 16), (1, 1, 1 / 16)):
                if 0 <= x + dx < w and y + dy < h and car[y + dy, x + dx]:
                    wa[y + dy, x + dx] += ea * f
                    wm[y + dy, x + dx] += em * f
    return idx


def pack(idx, at_pal, mt_pal, max_chars=MAX_CHARS):
    """Chars (char 0 blank) and the map, as car select keeps them; past
    max_chars, the two chars nearest alike in both liveries become one."""
    chars, cells = {bytes(64): 0}, []
    for cy in range(idx.shape[0] // 8):
        for cx in range(idx.shape[1] // 8):
            c = idx[8 * cy:8 * cy + 8, 8 * cx:8 * cx + 8].astype(np.uint8).tobytes()
            cells.append(chars.setdefault(c, len(chars)))
    table = np.array([np.frombuffer(c, np.uint8) for c in sorted(chars, key=chars.get)], int)
    cells = np.array(cells)
    while len(table) > max_chars:
        look = np.concatenate([at_pal[table], mt_pal[table]], -1).reshape(len(table), -1)
        cost = ((look[:, None] - look[None]) ** 2).sum(-1)
        cost[np.tril_indices(len(table))] = np.inf
        cost[:, 0] = cost[0] = np.inf              # char 0 stays the blank one
        keep, drop = np.unravel_index(np.argmin(cost), cost.shape)
        cells[cells == drop] = keep
        cells[cells > drop] -= 1
        table = np.delete(table, drop, 0)
    return table.astype(np.uint8).tobytes(), struct.pack(f'>{len(cells)}H', *(2 * cells))


class Picture:
    """A car's picture in both liveries: its chars, map and index picture;
    and either colours of its own (at, mt: 256 colours each, its own at
    OWN), each with a remap to CCE's colours for two players, or CCE's
    colours, the manual livery's through a remap (mt_remap only)."""
    def __init__(self, chars, cells, idx, at=None, mt=None, at_remap=None, mt_remap=None):
        self.chars, self.cells, self.idx = chars, cells, idx
        self.at, self.mt, self.at_remap, self.mt_remap = at, mt, at_remap, mt_remap


def nearest(colours, pal):
    """Each colour's nearest entry of CCE's palette, the halo's ramp left out."""
    usable = np.array([i for i in range(1, 256) if i not in HALO[:-1]])
    return usable[np.argmin(((colours[:, None] - pal[usable][None]) ** 2).sum(-1), 1)]


def drawn(poly, texes, pal):
    """A car in both liveries for the pictures below: its colours in each, the car's pixels, the halo."""
    (at, mt), cover = render(poly, texes)
    at, car, halo = finish(at, cover, pal)
    return at, finish(mt, cover, pal)[0], car, halo


def picture_in_cce(at, mt, car, halo, pal):
    """Its picture (Picture) in CCE's colours."""
    idx, remap = quantize(at, mt, car, halo, pal)
    chars, cells = pack(idx, pal, pal[remap])
    return Picture(chars, cells, idx, mt_remap=remap)


def picture(at, mt, car, halo, pal):
    """Its picture (Picture) in colours of its own."""
    c = own_colours(at, mt, car)
    at_pal, mt_pal = pal.copy(), pal.copy()
    at_pal[OWN[:len(c)]], mt_pal[OWN[:len(c)]] = c[:, :3], c[:, 3:]
    idx = diffuse(at, mt, car, halo, at_pal, mt_pal, np.concatenate([[HALO[-1]], OWN[:len(c)]]))
    chars, cells = pack(idx, at_pal, mt_pal)
    at_remap, mt_remap = np.arange(256), np.arange(256)
    at_remap[OWN], mt_remap[OWN] = nearest(at_pal[OWN], pal), nearest(mt_pal[OWN], pal)
    return Picture(chars, cells, idx, at_pal, mt_pal, at_remap, mt_remap)


def colour_word(c):
    """A colour as a CRAM word: 5 bits each, red lowest."""
    r, g, b = (int(round(v * 31)) for v in np.clip(c, 0, 1))
    return r | g << 5 | b << 10


def pictures_file(pictures):
    """PICS95.BIN, loaded at PICS_AT: the tag; a record's address for each
    car from 0 (0 for none; GALLOP_RECORD the Gallop's, for the Hornet on
    DUSA's body and the secret car); the end tag's address; the records
    (the code's copy_chars), each with its map, colours, remaps and chars
    after it; the end tag."""
    head = 4 + 4 * 11 + 4
    body = bytearray()
    at = {}
    for car, pic in sorted(pictures.items()):
        rec = PICS_AT + head + len(body)
        cells = pic.cells + bytes(-len(pic.cells) % 4)
        colours = [struct.pack(f'>{len(OWN)}H', *(colour_word(c) for c in p[OWN])) for p in (pic.at, pic.mt)]
        colours = [c + bytes(-len(c) % 4) for c in colours]
        map_at = rec + 28
        at_colours = map_at + len(cells)
        mt_colours = at_colours + len(colours[0])
        at_remap = mt_colours + len(colours[1])
        mt_remap = at_remap + 256
        chars_at = mt_remap + 256
        at[car] = rec
        body += struct.pack('>7I', len(pic.chars) // 2, map_at, chars_at, at_colours, mt_colours, at_remap,
                            mt_remap)
        body += cells + colours[0] + colours[1] + bytes(pic.at_remap.astype(np.uint8))
        body += bytes(pic.mt_remap.astype(np.uint8)) + pic.chars
    end = PICS_AT + head + len(body)
    out = struct.pack('>I', PICS_TAG) + b''.join(struct.pack('>I', at.get(car, 0)) for car in range(11))
    out += struct.pack('>I', end) + body + struct.pack('>I', PICS_TAG)
    assert PICS_AT + len(out) <= PICS_END, f'the pictures run to 0x{PICS_AT + len(out):X}'
    return bytes(out)


def car_textures(dusa, cce, car):
    """A car's textures on DUSA's body for render, automatic and manual: the '95 car of that number, or 0 DUSA's own."""
    sources = liveries.Sources(dusa, cce)
    if not car:
        return textures(sources.texpl, False), textures(sources.texpl, True)
    paint = liveries.NINETY_FIVE[car](sources)
    art = liveries.ninety_five_art(car, sources, ART_SCALE)
    return paint_textures(paint, False, art[0]), paint_textures(paint, True, art[1])


def body(dusa):
    return open(os.path.join(dusa, 'POLYGON.BIN'), 'rb').read()


def draw(job):
    """One car's picture, on a process of its own, and for DUSA's car the one in CCE's colours."""
    dusa, cce, car = job
    arc = open(os.path.join(cce, 'DAYTONA', 'ARC.DAT'), 'rb').read()
    pal = np.array([rgb(struct.unpack_from('>H', arc, PALETTE + 2 * i)[0]) for i in range(256)])
    seen = drawn(body(dusa), car_textures(dusa, cce, car), pal)
    return picture(*seen, pal), None if car else picture_in_cce(*seen, pal)


def main():
    dusa, cce, dst = sys.argv[1], sys.argv[2], sys.argv[3]
    cars = [0, *liveries.NINETY_FIVE]
    pictures = jobs.run(draw, [(dusa, cce, car) for car in cars])
    shared = pictures[0][1]
    pics95 = pictures_file({car - 1 if car else GALLOP_RECORD: p for car, (p, _) in zip(cars, pictures)})
    os.makedirs(dst, exist_ok=True)
    for name, data in (('PICS95.BIN', pics95), ('gallop.chars', shared.chars), ('gallop.map', shared.cells),
                       ('gallop.remap', bytes(shared.mt_remap.astype(np.uint8)))):
        with open(os.path.join(dst, name), 'wb') as f:
            f.write(data)
    print(f'car art: DUSA\'s car in both liveries, {len(shared.chars) // 64} chars (room for {MAX_CHARS}); '
          f'PICS95.BIN {len(pics95)} bytes for cars {sorted(liveries.NINETY_FIVE)}')


if __name__ == '__main__':
    import car_art                      # by its own name, for the processes that draw
    car_art.main()
