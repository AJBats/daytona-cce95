"""The art of the cars on DUSA's body for the name entry and the two-player result, apart from the code that
shows it: tools/name_pictures.py has the code and says what the pictures are.

usage: name_art.py <dusa extracted dir> <cce extracted dir> <art dir>
  Writes NAME95.BIN.

As with tools/car_art.py, nothing here may depend on the programs' source.
"""
import os
import struct
import sys

import numpy as np
from PIL import Image, ImageFilter

sys.path.insert(0, os.path.dirname(__file__))
import car_art as ca  # noqa: E402
import jobs  # noqa: E402
import liveries  # noqa: E402
import team_liveries  # noqa: E402

LOAD = 0x00220000                       # NAMED.BIN's place
PICTURE_SECTORS = 16                    # each picture's sectors in NAME95.BIN
KINDS = 5                               # the name entry's; the winner's and the loser's, each gearbox
TAG = 0x4E393550                        # 'N95P'
COLS, ROWS = 32, 12
W, H = 8 * COLS, 8 * ROWS
CAR_COLS, CAR_MID = (9, 247), 48        # where CCE's pictures put the car: its columns, its middle row
CAR_WIDTH = 80                          # at most this tall: DUSA's body is wider for its length than CCE's drawings
SHADOW, SHADOW_BLUR = (2, 2), 7         # the shadow's offset (down, right) and blur
MAX_CHARS = 378                         # as much as CCE's biggest picture takes
COLOURS = 255                           # palette entries 1-255; 0 is transparent
CCE_PALETTE = 0x25F5EC                  # CCE's pictures' palette in NAMED.BIN (the same in RESULT2P.BIN)

# the name entry's screen: the marble under the picture is its NBG0, 88 x 56 cells
NAME_AT = (160, 336)
NAME_BG = dict(base=LOAD, chars=0x26A4AC, map=0x275EF0, palette=0x278570)

# the two-player result: its marble is its NBG3
R2P_BASE, R2P_END = 0x06028000, 0x06099E20     # RESULT2P.BIN's place and its end
R2P_AT = ((80, 344), (368, 344))        # the winner's (player 1's) and the loser's places
R2P_BG = dict(base=R2P_BASE, chars=0x0603EC30, map=0x06033C20, palette=0x06049CB4)

# a picture: the tag, the chars' size, the map, the automatic and manual
# colours (the name entry's only), the chars
MAP_OFF = 8
AT_OFF = MAP_OFF + 2 * COLS * ROWS
MT_OFF = AT_OFF + 2 * 256
CHARS_OFF = MT_OFF + 2 * 256


def background(data, at, bg):
    """A screen's marble under a picture at (x, y): its 88 x 56 cell layer
    (bg: where data is loaded, its chars, map and palette), (H, W, 3)."""
    base = bg['base']
    pal = np.array([ca.rgb(c) for c in struct.unpack_from('>256H', data, bg['palette'] - base)])
    cells = struct.unpack_from(f'>{88 * 56}H', data, bg['map'] - base)
    idx = np.zeros((H, W), int)
    x, y = at
    for r in range(ROWS):
        for c in range(COLS):
            n = cells[(y // 8 + r) * 88 + x // 8 + c] & 0xFFF
            at_ = bg['chars'] - base + 32 * n
            idx[8 * r:8 * r + 8, 8 * c:8 * c + 8] = np.frombuffer(data, np.uint8, 64, at_).reshape(8, 8)
    return pal[idx]


def view(poly, texes):
    """The car nose left, as long as CCE's are here or as tall as CAR_WIDTH:
    ([colour for each of texes], coverage) at the picture's size."""
    imgs, cover = ca.render(poly, texes, size=(H, W), rows=CAR_COLS, mid=H - CAR_MID, width=CAR_WIDTH)
    s = ca.SS
    return [np.rot90(img).reshape(H, s, W, s, 3).mean(axis=(1, 3)) for img in imgs], np.rot90(cover).reshape(H, s, W, s).mean(axis=(1, 3))


def shadow(cover):
    """How dark the shadow makes the marble, 0-1: the car's coverage moved
    down and right, blurred, as CCE's pictures have it."""
    dy, dx = SHADOW
    s = np.zeros_like(cover)
    s[dy:, dx:] = cover[:H - dy, :W - dx]
    blur = Image.fromarray((s * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(SHADOW_BLUR))
    return np.clip(np.asarray(blur, float) / 255 * 2.2, 0, 1)


def record(idx, at_pal, mt_pal, colours=True):
    """A picture as NAME95.BIN keeps it (the colours only if colours)."""
    chars, cells = ca.pack(idx, at_pal, mt_pal, MAX_CHARS)
    words = [struct.pack('>256H', *(ca.colour_word(v) for v in p)) if colours else bytes(512) for p in (at_pal, mt_pal)]
    out = struct.pack('>II', TAG, len(chars)) + cells + words[0] + words[1] + chars
    assert len(cells) == AT_OFF - MAP_OFF and out[CHARS_OFF:] == chars
    assert len(out) <= PICTURE_SECTORS * 2048
    return out, len(chars) // 64


class Car:
    """A car's renders in both liveries, and its pictures over a marble."""
    def __init__(self, poly, at_tex, mt_tex):
        (self.at, self.mt), self.cover = view(poly, (at_tex, mt_tex))
        self.dark = shadow(self.cover)
        self.shown = (self.cover > 0.02) | (self.dark > 0.03)

    def over(self, img, marble):
        return img + marble * (1 - self.dark[..., None]) * (1 - self.cover[..., None])

    def own(self, marble):
        """The name entry's: one index picture, colours of its own for each livery."""
        at, mt = self.over(self.at, marble), self.over(self.mt, marble)
        c = ca.own_colours(at, mt, self.shown, n=COLOURS)
        at_pal, mt_pal = np.zeros((256, 3)), np.zeros((256, 3))
        at_pal[1:1 + len(c)], mt_pal[1:1 + len(c)] = c[:, :3], c[:, 3:]
        idx = ca.diffuse(at, mt, self.shown, np.zeros((H, W), int), at_pal, mt_pal, np.arange(1, 1 + len(c)))
        return record(idx, at_pal, mt_pal)

    def in_colours(self, marble, manual, pal):
        """A livery's picture in the palette pal (CCE's)."""
        img = self.over(self.mt if manual else self.at, marble)
        idx = ca.diffuse(img, img, self.shown, np.zeros((H, W), int), pal, pal, np.arange(1, 256))
        return record(idx, pal, pal, colours=False)


def draw(job):
    """One car's pictures, on a process of its own: [(bytes, chars)], by kind."""
    dusa, cce, car = job
    named, r2p = (open(os.path.join(cce, 'DAYTONA', n), 'rb').read() for n in ('NAMED.BIN', 'RESULT2P.BIN'))
    pal = np.array([ca.rgb(c) for c in struct.unpack_from('>256H', named, CCE_PALETTE - LOAD)])
    marbles = [background(named, NAME_AT, NAME_BG)] + [background(r2p, at, R2P_BG) for at in R2P_AT]
    c = Car(ca.body(dusa), *ca.car_textures(dusa, cce, car))
    return [c.own(marbles[0])] + [c.in_colours(marbles[1 + player], manual, pal)
                                  for player in (0, 1) for manual in (0, 1)]


def main():
    dusa, cce, dst = sys.argv[1], sys.argv[2], sys.argv[3]
    cars = [0, *team_liveries.CARS]
    places = [car - 1 if car else 0 for car in cars]
    assert sorted(places) == list(range(8))
    pics95 = bytearray(KINDS * 8 * PICTURE_SECTORS * 2048)
    most = 0
    for n, pictures in zip(places, jobs.run(draw, [(dusa, cce, car) for car in cars])):
        for kind, (data, chars) in enumerate(pictures):
            at = (8 * kind + n) * PICTURE_SECTORS * 2048
            pics95[at:at + len(data)] = data
            most = max(most, chars)
    os.makedirs(dst, exist_ok=True)
    with open(os.path.join(dst, 'NAME95.BIN'), 'wb') as f:
        f.write(pics95)
    print(f'name and result art: cars 0-7, at most {most} chars (room for {MAX_CHARS}); NAME95.BIN {len(pics95)} bytes')


if __name__ == '__main__':
    import name_art                     # by its own name, for the processes that draw
    name_art.main()
