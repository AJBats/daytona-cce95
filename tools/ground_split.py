"""Cuts the crowded squares of the courses' ground into quarters, for src/race/course/ground_find_near.s.

usage: ground_split.py <files dir> [--check]
  Rewrites the lists of each DAYTONA/CSn_COL.BIN there (docs of the file: tools/col_convert.py); the grids then point at
  the new ones. What the lists didn't use at the file's end takes the cuts, and each course is cut as finely as it has
  room for. CCE's own two courses had nearly none, so their files grow to Dinosaur Canyon's size (ROOM).

A square's list is a count and the pieces' numbers. The game takes the first piece that has the point in it, or else
the last one. A cut square has instead a word below 0 and four words: how many bytes on from the first word the lists
of its quarters are, or their cuts. Bit 0 of the quarter's number is the higher x, bit 1 the lower z.

A piece is left out of a quarter only when the game's own test can't pass anywhere in it. The test asks on which side of
each edge the point is, and a piece has it when all sides are the same. A side changes along a straight line, so when
all four corners of the quarter are on one side of an edge, so is every point in it. The square's last piece stays the
last of every quarter: the game gives it when no piece has the point.
The search doesn't look which way round a piece of three edges has the point, as CCE's test does: it takes that all of them
are wound the one way. A file with one that isn't is refused.
The files as they were are kept in build/ground, and as they are now in build/ground/cut, for
  tools/driving_test.py.
--check runs both searches on points in every square, on the edges of the pieces too, and compares.
"""
import argparse
import os
import random
import struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
UNCUT = os.path.join(ROOT, 'build', 'ground')
CUT = os.path.join(UNCUT, 'cut')
LOAD, PIECES, PIECE = 0x00220000, 0x8000, 52
MIDDLE, SQUARE = 0x40000000, 1 << 25        # the map's corner and a square's side, in the 20.12 numbers of the pieces
FILES = ['CS0_COL.BIN', 'CS1_COL.BIN', 'CS12_COL.BIN', 'CS2_COL.BIN', 'CS3_COL.BIN', 'CS4_COL.BIN']
ROOM = {'CS3_COL.BIN': 260416, 'CS4_COL.BIN': 260416}
DEEP = 4                                    # a quarter of a quarter ... this often: 2 units
SHORT = 5                                   # a list this short isn't cut


def edges(data, number):
    v = struct.unpack_from('>9i', data, PIECES + PIECE * number)
    p = [(v[k], v[k + 1]) for k in (1, 3, 5, 7)][:3 if v[0] & 1 else 4]
    return v[0] & 1, [(p[k], p[(k + 1) % len(p)]) for k in range(len(p))]


def side(edge, x, z):
    (ax, az), (bx, bz) = edge
    assert max(abs(ax - x), abs(az - z), abs(bx - x), abs(bz - z)) < 1 << 31
    s = (ax - x) * (bz - z) - (bx - x) * (az - z)
    assert abs(s) < 1 << 63
    return s


def reaches(piece, x, z, size):
    """Whether the test can pass for a point of the square whose lowest corner is (x, z)."""
    three, es = piece
    over = under = True
    for e in es:
        s = [side(e, x + i, z + j) for i in (0, size - 1) for j in (0, size - 1)]
        over &= max(s) >= 0
        under &= min(s) < 0
    return over or under and not three


def holds(piece, x, z):
    three, es = piece
    s = [side(e, x, z) >= 0 for e in es]
    return all(s) or not three and not any(s)


def wound_wrong(pieces):
    """The pieces of three edges wound the other way: CCE's test never passes in them, but ground_find_near would stop
    there. The three sides of a point add up to twice the area, so in any other piece they can't all be below 0."""
    return [i for i, (three, es) in sorted(pieces.items()) if three and side(es[0], *es[1][1]) < 0]


def cut(ids, pieces, x, z, size, deep):
    """(ids, its four quarters or None)"""
    if deep == 0 or len(ids) <= SHORT:
        return ids, None
    half = size // 2
    parts = []
    for q in range(4):
        qx, qz = x + (q & 1) * half, z + (1 - (q >> 1)) * half
        parts.append(tuple(i for i in ids[:-1] if reaches(pieces[i], qx, qz, half)) + ids[-1:])
    if sum(map(len, parts)) > 3 * len(ids):
        return ids, None
    return ids, [cut(p, pieces, x + (q & 1) * half, z + (1 - (q >> 1)) * half, half, deep - 1)
                 for q, p in enumerate(parts)]


def write(out, at, node, limit):
    """Adds a node to out; its place. A list that is there already, near enough behind, is used again."""
    ids, parts = node
    if parts is None or len(ids) <= limit:
        if at.get(ids) is None:
            at[ids] = len(out)
            out += struct.pack(f'>{len(ids) + 1}H', len(ids), *ids)
        return at[ids]
    here = len(out)
    out += struct.pack('>H8x', 0x8000)
    mine = {}                               # places count on from the cut, so only what comes after it will do
    for q, part in enumerate(parts):
        struct.pack_into('>H', out, here + 2 + 2 * q, write(out, mine, part, limit) - here)
    return here


def squares(data):
    """{(list's place, its square): the grids' places that point there}"""
    out = {}
    for i in range(0x2000):
        p = struct.unpack_from('>I', data, 4 * i)[0]
        if p:
            out.setdefault((p - LOAD, i & 0xFFF), []).append(4 * i)
    return out


def find(data, grid, x, z):
    """What the game finds: the piece's number, and how many it tried."""
    right, down = x + MIDDLE, MIDDLE - z
    p = struct.unpack_from('>I', data, grid + 4 * ((down >> 25 << 6) + (right >> 25)))[0] - LOAD
    bit = 24
    while struct.unpack_from('>h', data, p)[0] < 0:
        p += struct.unpack_from('>H', data, p + 2 + 2 * ((down >> bit & 1) * 2 + (right >> bit & 1)))[0]
        bit -= 1
    n = struct.unpack_from('>H', data, p)[0]
    ids = struct.unpack_from(f'>{n}H', data, p + 2)
    return next(((i, k) for k, i in enumerate(ids, 1) if holds(edges(data, i), x, z)), (ids[-1], n))


def split(name, data):
    room = ROOM.get(name, len(data))
    was = squares(data)
    lists = {p: struct.unpack_from('>%dH' % struct.unpack_from('>H', data, p)[0], data, p + 2) for p, _ in was}
    start = min(lists)
    end = max(p + 2 + 2 * len(ids) for p, ids in lists.items())
    assert not any(data[end:]), 'something lies behind the lists'
    pieces = {i: edges(data, i) for ids in lists.values() for i in ids}
    assert PIECES + PIECE * (max(pieces) + 1) <= start
    if wrong := wound_wrong(pieces):
        raise SystemExit(f'{name}: {len(wrong)} pieces of three edges are wound the wrong way for ground_find_near.s, the '
                         f'first is {wrong[0]}')
    trees = {(p, s): cut(lists[p], pieces, (s & 63) * SQUARE - MIDDLE, MIDDLE - (s >> 6) * SQUARE - SQUARE + 1, SQUARE, DEEP)
             for p, s in was}
    for limit in range(SHORT, 1000):
        out, at, places = bytearray(), {}, {}
        for k, tree in trees.items():
            places[k] = write(out, at, tree, limit)
        if start + len(out) <= room:
            break
    new = bytearray(data[:start]) + out
    new += bytes(max(len(data), len(new) + 3 & ~3) - len(new))
    for k, grids in was.items():
        for g in grids:
            struct.pack_into('>I', new, g, LOAD + start + places[k])
    return bytes(new), limit, start + len(out)


def check(old, new, rng):
    """Points of every square: the same piece from both."""
    n = tried = before = worst = worst_before = 0
    for (p, s), grids in squares(old).items():
        ids = struct.unpack_from('>%dH' % struct.unpack_from('>H', old, p)[0], old, p + 2)
        x0, z0 = (s & 63) * SQUARE - MIDDLE, MIDDLE - (s >> 6) * SQUARE - SQUARE + 1
        points = [(rng.randrange(SQUARE), rng.randrange(SQUARE)) for _ in range(12)]
        points += [(a, b) for a in (0, SQUARE // 2 - 1, SQUARE // 2, SQUARE - 1) for b in (0, SQUARE // 2 - 1, SQUARE // 2, SQUARE - 1)]
        points = [(x0 + a, z0 + b) for a, b in points]
        for i in rng.sample(ids, min(8, len(ids))):     # corners, places on edges, and right beside them
            for (ax, az), (bx, bz) in edges(old, i)[1]:
                t = rng.random()
                for x, z in ((ax, az), (int(ax + t * (bx - ax)), int(az + t * (bz - az)))):
                    points += [(x + a, z + b) for a, b in ((0, 0), (1, 0), (0, 1), (-1, -1))]
        for x, z in points:
            if x0 <= x < x0 + SQUARE and z0 <= z < z0 + SQUARE:
                a, b = find(old, grids[0] & 0x4000, x, z), find(new, grids[0] & 0x4000, x, z)
                assert a[0] == b[0], (s, x, z, a, b)
                n, before, tried = n + 1, before + a[1], tried + b[1]
                worst, worst_before = max(worst, b[1]), max(worst_before, a[1])
    return f'{n:,} points the same; pieces tried: {before / n:.1f} before, {tried / n:.1f} now, at most {worst_before} and {worst}'


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('files')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    os.makedirs(CUT, exist_ok=True)
    for name in FILES:
        path = os.path.join(a.files, 'DAYTONA', name)
        old = open(path, 'rb').read()
        if any(struct.unpack_from('>h', old, p)[0] < 0 for p, _ in squares(old)):
            raise SystemExit(f'{name} is cut already')
        new, limit, end = split(name, old)
        print(f'{name}: lists of up to {limit}, {len(new):,} bytes, {len(new) - end:,} of them free', check(old, new, random.Random(1)) if a.check else '',
              flush=True)
        open(os.path.join(UNCUT, name), 'wb').write(old)
        open(os.path.join(CUT, name), 'wb').write(new)
        open(path, 'wb').write(new)


if __name__ == '__main__':
    main()
