"""Chooses the course textures tools/turn_quads.py turns, by what turning them
saved VDP1 over a lap of each course, and writes tools/turned_quads.json.

usage: turn_choice.py <cce extracted dir> <base run> <trial run>
  The runs are tools/vdp1_lap.py's (build/vdp1cost/<run>_<course>): base of
  a disc with nothing turned, trial of one with every texture that can turn
  turned (TURNED_QUADS naming a list of them all, turn_choice.py --all
  writes it).
usage: turn_choice.py <cce extracted dir> --all <list.json>
usage: turn_choice.py <cce extracted dir> --heavy <run>
  From one run of a disc built with tools/turned_quads.json as it is: every
  course quad drawn whole (not a cut piece) costed again turned a quarter
  the other way (tools/vdp1x_eval.Coster, the calibrated VDP1), and each
  texture's turn kept or changed by the time it saves over 85% of a frame,
  summed over the lap's frames (where none of its frames goes over 85%, by
  the time it saves over all of them). The frames near VDP1's budget are
  the ones that matter; most frames have time to spare.
usage: turn_choice.py <cce extracted dir> --races <race> [race ...] [--check <race> ...]
  The same from races in the pack (tools/vdp1_race.py run, on any disc with
  tools/turned_quads.json as it is), a texture at a time: the one whose
  change takes the most off the time over 82% of a frame, until none takes
  2% of a frame off a race. A turned quad starts from whichever edge the
  race's line direction rule picks (docs/performance.md). Textures with
  strips stay as they are: the strips are cut from them. --check: races
  the choice is only judged on.

Both runs' races start on the same frame and the game's state doesn't
depend on what VDP1 draws, so frame for frame the logs hold the same
commands, a turned texture's quads drawn the other way in the trial. A
texture is chosen when its quads took fewer cycles turned, summed over the
lap's frames that both runs finished (a frame VDP1 didn't finish has its log
run on into the next plots).

Turning saves lines, a fixed time each, when a quad's lines run across its
short side; but a quad in perspective is a trapezoid, and turned its lines
all start from the narrow edge and pile up there, so it can draw more
pixels than it saves lines. Estimates from the edges alone chose textures
that cost more turned (2026-11-07, docs/performance.md); hence measuring.
"""
import csv
import glob
import json
import os
import sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import turn_quads  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
F = 28636360 // 30          # VDP1 cycles in a 30 fps frame
NAMES = ['t7', 'dino', 'sea', 'np', 'desert']
SINGLE = 1300               # a log longer than this ran into the next plot


def turnable(cce, c):
    mdl = open(os.path.join(cce, 'DAYTONA', f'COURSE{c}.MDL'), 'rb').read()
    _, records, blocks = turn_quads.tables(mdl)
    quads, tris = set(), set()
    for o, a, w, k in turn_quads.polygons(mdl, blocks):
        if (a >> 5) & 15 == 2 and w // 8 < len(records):
            (tris if k == 3 else quads).add((records[w // 8][2], records[w // 8][3]))
    return records, sorted(t for t in quads - tris if (t[1] & 0xFF) % 8 == 0)


def per_texture(path, tex_vram, clut_end, turned):
    """Cycles by (texture, size as unturned) in one log, or None for a log that ran on."""
    rows = list(csv.DictReader(open(path)))
    if len(rows) > SINGLE:
        return None
    out = defaultdict(int)
    for r in rows:
        if int(r['ctrl']) & 0xF != 2:
            continue
        at = int(r['srca']) * 8 - tex_vram - clut_end
        if at < 0 or at % 8:
            continue
        size = int(r['size'])
        if turned:      # back to the unturned size: w' = h, h' = w
            size = ((size & 0xFF) // 8 << 8) | (size >> 8) * 8
        out[(at // 8, size)] += int(r['cycles'])
    return out


def heavy(cce, run):
    """turned_quads.json's choices made again from one run of a disc with them (see the usage)."""
    import numpy as np
    import vdp1x_eval as ev
    path = os.path.join(ROOT, 'tools', 'turned_quads.json')
    current = json.load(open(path))
    coster = ev.Coster()
    unturn = lambda size: ((size & 0xFF) // 8 << 8) | (size >> 8) * 8
    for c, name in enumerate(NAMES):
        d = os.path.join(ROOT, 'build', 'vdp1cost', f'{run}_{name}')
        logs = sorted(glob.glob(os.path.join(d, 'f*.csv')))
        if not logs:
            print(f'course {c}: no logs')
            continue
        records, can = turnable(cce, c)
        can = set(can)
        now = {tuple(k) for k in current['courses'].get(str(c), [])}
        clut_end = max(r[1] for r in records) * 8 + 32
        tex = open(os.path.join(cce, 'DAYTONA', f'COURSE{c}.TEX'), 'rb').read()
        tex_vram = open(os.path.join(d, 'vram.bin'), 'rb').read().find(tex[:0x400])
        totals, gain = [], defaultdict(list)
        for p in logs:
            rows = list(csv.DictReader(open(p)))
            if len(rows) > SINGLE:
                continue
            fi = len(totals)
            totals.append(sum(int(r['cycles']) for r in rows))
            for r in rows:
                ctrl, pmod = int(r['ctrl']), int(r['pmod'])
                at = int(r['srca']) * 8 - tex_vram - clut_end
                if ctrl & 0xF != 2 or at < 0 or at % 8:
                    continue
                size = int(r['size'])
                key = (at // 8, unturn(size)) if (at // 8, unturn(size)) in now else (at // 8, size)
                w, h = (size >> 8) * 8, size & 0xFF
                if key not in can or not w or h % 8:
                    continue
                pts = [(int(r['x' + k]), int(r['y' + k])) for k in 'abcd']
                flips = (ctrl >> 4) & 3
                tflips = ((flips & 1) << 1) | (flips >> 1)
                k1 = coster.cost((ctrl & ~0x30) | (tflips << 4), pmod, ((h // 8) << 8) | w, pts[1:] + pts[:1])
                gain[key].append((fi, int(r['cycles']) - k1))
        totals = np.array(totals, float)
        chosen = set(now)
        flipped = 0
        for key, gs in gain.items():
            g = np.zeros(len(totals))
            for fi, v in gs:
                g[fi] += v
            over = (np.maximum(totals - 0.85 * F, 0) - np.maximum(totals - g - 0.85 * F, 0)).sum()
            if over > 0 or (over == 0 and g.sum() > 0):
                chosen ^= {key}
                flipped += 1
        current['courses'][str(c)] = [list(k) for k in sorted(chosen)]
        print(f'course {c}: {len(totals)} frames; {flipped} textures change, {len(chosen)} of {len(can)} turned '
              f'(were {len(now)})')
    current['note'] = ('tools/turn_choice.py --heavy: the textures tools/turn_quads.py turns, by course: '
                       '[texture (8-byte units past the colour tables), size (width / 8 << 8 | height)]')
    json.dump(current, open(path, 'w'), indent=1)
    print(path)


def past(p):
    """How far a corner lies past the race's view box."""
    return max(abs(p[0]) - 176, abs(p[1]) - 135, 0)


def race_gains(args):
    """A race's heavy frames: their VDP1 times, and by texture the time turning it the other way saves in each."""
    import numpy as np
    import vdp1_race as vr
    import vdp1x_eval as ev
    cce, name = args
    race, own, raw, lists = vr.load(name, [os.path.join(ROOT, 'build', 'cce_files', 'DAYTONA'),
                                           os.path.join(cce, 'DAYTONA')])
    c = NAMES.index(race['course'])
    now = {tuple(k) for k in json.load(open(os.path.join(ROOT, 'tools', 'turned_quads.json')))['courses'][str(c)]}
    strips = {(x['srca'], x['size']) for x in json.load(open(ev.CHOICES))['courses'].get(str(c), [])}
    recs, can = turnable(cce, c)
    can = set(can)
    first = 0x10100 + max(r[1] for r in recs) * 8 + 32
    end = 0x10100 + os.path.getsize(os.path.join(cce, 'DAYTONA', f'COURSE{c}.TEX'))
    unturn = lambda size: ((size & 0xFF) // 8 << 8) | (size >> 8) * 8
    coster, gain, memo = ev.Coster(), {}, {}
    totals = np.array([r[:, 1].sum() for r in lists], float)
    frames = np.flatnonzero(totals > 0.8 * F)
    for n, i in enumerate(frames):
        words = vr.commands(raw[i * vr.TABLE:(i + 1) * vr.TABLE])[lists[i][:, 0] // 4].astype(int)
        for cycles, w in zip(lists[i][:, 1], words):
            at, size = int(w[4]) * 8, int(w[5])
            if w[0] & 15 != 2 or cycles < 200 or not first <= at < end or (w[4], size) in strips:
                continue
            key = ((at - first) // 8, unturn(size))
            if key not in now:
                key = (key[0], size)
            width, height = (size >> 8) * 8, size & 0xFF
            if key not in can or not width or height % 8:
                continue
            quad = w[[0, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13]].tobytes()
            if quad not in memo:
                xy = [(int(x) + 0x8000 & 0xFFFF) - 0x8000 for x in w[6:14]]
                pts = list(zip(xy[::2], xy[1::2]))
                pts = pts[1:] + pts[:1]
                flips = (w[0] >> 4) & 3
                flips = ((flips & 1) << 1) | (flips >> 1)
                if past(pts[0]) + past(pts[3]) > past(pts[1]) + past(pts[2]):
                    pts, flips = [pts[1], pts[0], pts[3], pts[2]], flips ^ 1
                memo[quad] = coster.cost(int(w[0] & ~0x30) | int(flips) << 4, int(w[2]), ((height // 8) << 8) | width, pts)
            gain.setdefault(key, np.zeros(len(frames)))[n] += int(cycles) - memo[quad]
    return c, name, totals[frames], gain, now, len(lists)


def races(cce, names, checks):
    """turned_quads.json's choices made again from races in the pack (see the usage)."""
    import numpy as np
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(3) as pool:
        got = list(pool.map(race_gains, [(cce, n) for n in names + checks]))
    path = os.path.join(ROOT, 'tools', 'turned_quads.json')
    current = json.load(open(path))
    for c in sorted({g[0] for g in got}):
        train = [g for g in got if g[0] == c and g[1] in names]
        now, changed = got[[g[0] for g in got].index(c)][4], []
        cur = [g[2].copy() for g in train]
        over = lambda x: np.maximum(x - 0.82 * F, 0).sum()
        left = {k for g in train for k in g[3]}
        while left:
            saves = lambda k: sum(over(t) - over(t - g[3][k]) for t, g in zip(cur, train) if k in g[3])
            best = max(left, key=saves)
            if saves(best) <= 0.02 * F * len(train):
                break
            changed.append(best)
            left.discard(best)
            cur = [t - g[3][best] if best in g[3] else t for t, g in zip(cur, train)]
        current['courses'][str(c)] = [list(k) for k in sorted(now ^ set(changed))]
        print(f'course {c}: {len(changed)} textures change, {len(now ^ set(changed))} turned (were {len(now)})')
        for _, name, t, gain, _, n in (g for g in got if g[0] == c):
            new = t - sum((gain[k] for k in changed if k in gain), np.zeros(len(t)))
            print(f'  {name}{"" if name in names else " (not chosen from)"}: of {n} lists, over ' + ', '.join(
                f'{x}%: {(t > x / 100 * F).sum()} -> {(new > x / 100 * F).sum()}' for x in (85, 90, 92.7, 96.5))
                + f'; most {100 * t.max() / F:.1f}% -> {100 * new.max() / F:.1f}%')
    json.dump(current, open(path, 'w'), indent=1)
    print(path)


def main():
    cce = sys.argv[1]
    if sys.argv[2] == '--races':
        names = sys.argv[3:]
        at = names.index('--check') if '--check' in names else len(names)
        races(cce, names[:at], names[at + 1:])
        return
    if sys.argv[2] == '--all':
        out = {'courses': {str(c): [list(t) for t in turnable(cce, c)[1]] for c in range(5)}}
        json.dump(out, open(sys.argv[3], 'w'))
        return
    if sys.argv[2] == '--heavy':
        heavy(cce, sys.argv[3])
        return
    base, trial = sys.argv[2], sys.argv[3]
    out = {'note': 'tools/turn_choice.py: the textures tools/turn_quads.py turns, by course: '
                   '[texture (8-byte units past the colour tables), size (width / 8 << 8 | height)]',
           'courses': {}}
    for c, name in enumerate(NAMES):
        dirs = [os.path.join(ROOT, 'build', 'vdp1cost', f'{run}_{name}') for run in (base, trial)]
        if not all(glob.glob(os.path.join(d, 'f*.csv')) for d in dirs):
            print(f'course {c}: no logs')
            continue
        records, can = turnable(cce, c)
        clut_end = max(r[1] for r in records) * 8 + 32
        tex = open(os.path.join(cce, 'DAYTONA', f'COURSE{c}.TEX'), 'rb').read()
        tex_vram = open(os.path.join(dirs[0], 'vram.bin'), 'rb').read().find(tex[:0x400])
        before, after = defaultdict(int), defaultdict(int)
        frames = 0
        for path in sorted(glob.glob(os.path.join(dirs[0], 'f*.csv'))):
            other = os.path.join(dirs[1], os.path.basename(path))
            if not os.path.exists(other):
                continue
            b = per_texture(path, tex_vram, clut_end, False)
            t = per_texture(other, tex_vram, clut_end, True)
            if b is None or t is None:
                continue
            frames += 1
            for k, v in b.items():
                before[k] += v
            for k, v in t.items():
                after[k] += v
        chosen = sorted(k for k in can if after.get(k, 0) < before.get(k, 0))
        saved = sum(before[k] - after[k] for k in chosen)
        all_turned = sum(before[k] - after.get(k, 0) for k in can if k in before)
        out['courses'][str(c)] = [list(k) for k in chosen]
        print(f'course {c}: {frames} frames both runs finished; {len(chosen)} of {len(can)} textures save '
              f'{100 * saved / frames / F:.1f}% of a frame on average (all turned: {100 * all_turned / frames / F:+.1f}%)')
    path = os.path.join(ROOT, 'tools', 'turned_quads.json')
    json.dump(out, open(path, 'w'), indent=1)
    print(path)


if __name__ == '__main__':
    main()
