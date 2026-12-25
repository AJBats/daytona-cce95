"""Do the cars do the same in two builds? Both race the same course with the same pad, and tick by tick everything the
race keeps in memory is compared, and the computer's cars' records.

usage: same_race.py BEFORE.cue BEFORE.elf AFTER.cue AFTER.elf [--course t7] [--ticks N] [--slow MASTER SLAVE] [--early]
  The .elf is the disc's race program, for its labels; a pointer into the program counts as the same when it leads to
  the same label. A bot drives (tools/cpu_med.py). It decides from the memory that is compared, so the pads are the
  same until something differs.
  A tick that takes a field longer in one build only gets another pad: so the CPUs run fast enough here for none to,
  and --slow says how fast (tools/cpu_med.py has the Saturn's: 1350 1380). A slower slave than master makes the master
  wait for it more often, which is where src/race/ai/ai_early.s steps in: --early counts the ticks it does.
  The memory is read a field after a tick began. By then the tick before is over, on both CPUs, but one build may be
  further into this one. So a value may differ if one build has what the other shows a tick before or after, or if
  both have the same before and after, and in one tick of twenty at most: 'read a moment apart'.
"""
import argparse
import bisect
import os
import struct
import sys
import threading

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cpu_med  # noqa: E402
from cpu_med import Driver, Mednafen, race_state, symbols  # noqa: E402

AI_CAR = 0x100
# The course drawing's own notes. Who draws which sectors goes by the time the last ones took, so they differ from
# build to build, and the memory is read while it draws.
DRAWING = {'MASTER_SECTORS_FROM', 'MASTER_SECTORS_TO', 'SLAVE_SECTORS_TIME', 'SECTORS_DRAWN', 'SECTOR_CORNER',
           'VIEW_MATRIX_FOR_SECTORS', 'VDP1_NEXT'}
# The recorder leaves a byte of the stack that it never wrote behind each player's seven, and never reads it
# (docs/driving_proof.md, leftover stack bytes)
LEFTOVER = {'PAD_WAS+7', 'PAD_WAS+13'}


def run(a, side, cue, elf, out):
    race = symbols(elf)
    ticks_at = race['main_frame_count']
    m = Mednafen(cue, f'same_{side}_{a.name}')
    try:
        race_state(m, a.course, os.path.join(ROOT, 'build', 'cpu_med', 'states_' + os.path.basename(os.path.dirname(cue))))
        start, end = race['race_ram'] & ~3, race['race_ram_end']
        drive = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', a.course + '.csv'))
        left = race.get('.L_ai_early_left') if a.early else None
        last, fields, late, early, cars = None, 0, [], 0, None
        while len(out) < a.ticks:
            m.frames(1)
            fields += 1
            t = m.word(ticks_at)
            if t == last:
                continue
            if last is not None and fields > 2:
                late.append(len(out))
            fields, last = 0, t
            ram = m.read(start, end - start)
            first = struct.unpack_from('>I', ram, race['AI_CARS_FIRST'] - start)[0]
            if cars is None and first >> 24 == 6:
                cars = first & ~0xFF
            out.append((ram, m.read(cars, 40 * AI_CAR) if cars else b''))
            if left:
                early += m.word(left) != 0xFFFFFFFF
                m.send(f'poke {left:08X} FF FF FF FF', 'poke')
            drive.step()
        print(f'{side}: {len(out)} ticks, longer than two fields: {late}' + (f'; early cars in {early}' if left else ''), flush=True)
    finally:
        m.quit()


def mover(before, after):
    """An address in the program after -> where the label it follows was before."""
    old, new = symbols(before), symbols(after)
    at = sorted((v, old[k] - v) for k, v in new.items() if k in old and 0x06028000 <= v < 0x06057800)
    places = [v for v, _ in at]

    def where(y):
        i = bisect.bisect_right(places, y) - 1
        return y + at[i][1] if i >= 0 and y < 0x06057800 else y
    return where


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    for n in ('before', 'before_elf', 'after', 'after_elf'):
        ap.add_argument(n)
    ap.add_argument('--course', default='t7')
    ap.add_argument('--ticks', type=int, default=1300)
    ap.add_argument('--slow', nargs=2, default=('1000', '1000'))
    ap.add_argument('--early', action='store_true')
    a = ap.parse_args()
    a.name = '_'.join((a.course,) + tuple(a.slow))
    cpu_med.SLOW = tuple(a.slow)
    outs = [], []
    if symbols(a.before_elf)['race_ram'] != symbols(a.after_elf)['race_ram']:
        sys.exit('the variables have moved, and they are compared address by address')
    jobs = [threading.Thread(target=run, args=(a, *j)) for j in
            (('before', a.before, a.before_elf, outs[0]), ('after', a.after, a.after_elf, outs[1]))]
    for j in jobs:
        j.start()
    for j in jobs:
        j.join()
    old, where = symbols(a.before_elf), mover(a.before_elf, a.after_elf)
    start = old['race_ram'] & ~3
    names = sorted((v, k) for k, v in old.items() if start <= v < old['race_ram_end'] and not k.startswith('.'))

    def name_of(at):
        v, k = names[bisect.bisect_right(names, (at, '~')) - 1]
        return k if at == v else f'{k}+{at - v:X}'

    def first_differing(x, y, i):
        return next(b for b in range(i, i + 4) if x[b] != y[b])

    def apart(k, t, i):
        """Whether each byte that differs in tick t is, in one build, what the other has there a tick before or after, or
        both have the same there before and after."""
        x, y = outs[0][t][k], outs[1][t][k]
        near = [(outs[0][u][k], outs[1][u][k]) for u in (t - 1, t + 1) if 0 <= u < n]
        return all(x[b] == y[b] or any(x[b] == q[b] or y[b] == p[b] for p, q in near) or
                   all(p[b] == q[b] for p, q in near) for b in range(i, i + 4))

    differ, n = {}, min(map(len, outs))
    for t in range(n):
        for k in (0, 1):
            x, y = outs[0][t][k], outs[1][t][k]
            if x == y:
                continue
            for i in range(0, min(len(x), len(y)) & ~3, 4):
                if x[i:i + 4] != y[i:i + 4]:
                    p, q = (struct.unpack_from('>I', v, i)[0] for v in (x, y))
                    if p >> 24 == q >> 24 and p >> 24 in (0x06, 0x26) and where(q & 0x0FFFFFFF) == p & 0x0FFFFFFF:
                        continue
                    what = f'computer\'s car +{i % AI_CAR:X}' if k else name_of(start + first_differing(x, y, i))
                    if what in LEFTOVER:
                        continue
                    d = differ.setdefault(what, [t, 0, f'{p:08X} {q:08X}', t, True])
                    if d[4] and not apart(k, t, i):
                        d[2] = f'in tick {t} ' + ', '.join(' '.join(o[u][k][i:i + 4].hex() for o in outs)
                                                          for u in range(max(t - 1, 0), min(t + 2, n)))
                        d[4] = False
                    d[1:4] = d[1] + 1, d[2], t
    bad = 0
    for what, (t, c, values, till, soon) in sorted(differ.items(), key=lambda q: q[1][0]):
        drawing = what.split('+')[0] in DRAWING
        soon = soon and c <= n / 20
        bad += not (drawing or soon)
        if bad <= 40:
            print(f'{what}: first in tick {t}, {values}, {c} longs in all, till tick {till}' +
                  (' (the drawing\'s)' if drawing else ' (read a moment apart)' if soon else ' DIFFERS'))
    same = n == a.ticks and not bad
    print(f'{n} ticks of {a.course}:', 'the same' if same else 'DIFFERENT')
    return not same


if __name__ == '__main__':
    sys.exit(main())
