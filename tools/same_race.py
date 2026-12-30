"""Do the cars do the same in two builds? Both race the same course with the same pad, and tick by tick everything the
race keeps in memory is compared, and the computer's cars' records.

usage: same_race.py BEFORE.cue BEFORE.elf AFTER.cue AFTER.elf [--course t7] [--ticks N] [--slow MASTER SLAVE] [--skill 0-3] [--early] [--end]
  The .elf is the disc's race program, for its labels; a pointer into the program counts as the same when it leads to
  the same label. A bot drives (tools/cpu_med.py). It decides from the memory that is compared, so the pads are the
  same until something differs.
  A tick that takes a field longer in one build only gets another pad: so the CPUs run fast enough here for none to,
  and --slow says how fast (tools/cpu_med.py has the Saturn's: 1350 1380). A slower slave than master makes the master
  wait for it more often, which is where src/race/ai/ai_early.s steps in: --early counts the ticks it does, at least:
  a tick in which it stopped at the same car as the last time is not seen.
  The memory is read a field after a tick began. By then the tick before is over, on both CPUs, but one build may be
  further into this one. So a value may differ if one build has what the other shows a tick before or after, or if
  both have the same before and after: 'read a moment apart'. With the early steps that can be in most ticks. But a
  number that differs in RUN ticks on end counts as different: then one build is behind.
  --end reads it as the master comes to the race program for the next tick instead, and says how often the slave still had
  work then. With the CPUs fast (--slow 100 100) it has none, and then nothing is read in the middle of a step: the one to
  use when the builds differ in how fast the slave is.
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
RACE_PROGRAM = 0x06028000        # its start, which the main loop calls once a tick
SLAVE_ROUTINE = 0x06005100       # what the slave is to run, 0 once it is done (src/memory.s)
RUN = 100
# The course drawing's own notes. Who draws which sectors goes by the time the last ones took, so they differ from
# build to build, and the memory is read while it draws.
DRAWING = {'MASTER_SECTORS_FROM', 'MASTER_SECTORS_TO', 'SLAVE_SECTORS_TIME', 'SECTORS_DRAWN', 'SECTOR_CORNER',
           'VIEW_MATRIX_FOR_SECTORS', 'VDP1_NEXT'}
# The recorder leaves a byte of the stack that it never wrote behind each player's seven, and never reads it
# (docs/driving_proof.md, leftover stack bytes)
LEFTOVER = {'PAD_WAS+7', 'PAD_WAS+13'}


def places(race):
    """Where a build has the race's variables: from, to."""
    return [(race[n] & ~3, race[n + '_end']) for n in ('race_ram', 'race_far_ram', 'race_model_ram') if n in race]


def variables(race):
    """A build's variables in order, but for the names of the stretches: [(address, name)]."""
    return sorted((v, k) for k, v in race.items() if any(first <= v < end for first, end in places(race))
                  and not k.startswith(('.', 'race_ram', 'race_far_ram', 'race_model_ram')))


def in_order(ram, race, names):
    """A tick's variables as one string, each name's as long as names, the other build's, has it."""
    out = []
    for name, size in names:
        first = max(f for f in ram if f <= race[name])
        out.append(ram[first][race[name] - first:race[name] - first + size])
    return b''.join(out)


def run(a, side, cue, elf, out):
    race = symbols(elf)
    ticks_at = race['main_frame_count']
    m = Mednafen(cue, f'same_{side}_{a.name}')
    try:
        race_state(m, a.course, os.path.join(ROOT, 'build', 'scratch', 'cpu_med', 'states_' + os.path.basename(os.path.dirname(cue)) +
                                       ('' if a.skill is None else f'_skill{a.skill}')), a.skill)
        start, parts = race['race_ram'] & ~3, places(race)
        drive = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', a.course + '.csv'))
        stopped_at = race.get('.L_ai_early_car') if a.early else None     # the car and how many are left; only read
        last, fields, late, early, cars, stopped = None, 0, [], 0, None, None
        busy = 0
        if a.end:
            m.send(f'breakpoint {RACE_PROGRAM:08X}', 'ok breakpoint')
        while len(out) < a.ticks:
            if a.end:
                m.send('run', 'break pc=')
            else:
                m.frames(1)
                fields += 1
            t = m.word(ticks_at)
            if t == last:
                continue
            if last is not None and fields > 2:
                late.append(len(out))
            fields, last = 0, t
            busy += a.end and m.word(SLAVE_ROUTINE) != 0
            ram = {first: m.read(first, end - first) for first, end in parts}
            first = struct.unpack_from('>I', ram[start], race['AI_CARS_FIRST'] - start)[0]
            if cars is None and first >> 24 == 6:
                cars = first & ~0xFF
            out.append((ram, m.read(cars, 40 * AI_CAR) if cars else b''))
            if stopped_at:
                was, stopped = stopped, m.read(stopped_at, 8)
                early += was is not None and stopped != was
            drive.step()
        if a.end:
            m.send('breakpoint_clear', 'ok breakpoint_clear')    # it can't quit while stopped
        print(f'{side}: {len(out)} ticks, ' + (f'the slave still busy after {busy}' if a.end else f'longer than two fields: {late}') + (f'; early cars in at least {early}' if stopped_at else ''), flush=True)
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
    ap.add_argument('--skill', type=int, help='DIFFICULTY: 0 to 2, or 3 for the arcade\'s cars; the save\'s without it')
    ap.add_argument('--early', action='store_true')
    ap.add_argument('--end', action='store_true')
    a = ap.parse_args()
    a.name = '_'.join((a.course,) + tuple(a.slow)) + ('' if a.skill is None else f'_skill{a.skill}')
    cpu_med.SLOW = tuple(a.slow)
    outs = [], []
    jobs = [threading.Thread(target=run, args=(a, *j)) for j in
            (('before', a.before, a.before_elf, outs[0]), ('after', a.after, a.after_elf, outs[1]))]
    for j in jobs:
        j.start()
    for j in jobs:
        j.join()
    old, where = symbols(a.before_elf), mover(a.before_elf, a.after_elf)
    # each variable of the build before against the same one after, wherever it stands there
    listed, ends = variables(old), dict(places(old))
    sizes = []
    for i, (v, k) in enumerate(listed):
        end = next(e for f, e in ends.items() if f <= v < e)
        sizes.append((k, (min(listed[i + 1][0], end) if i + 1 < len(listed) and listed[i + 1][0] > v else end) - v))
    sizes = [(k, n) for i, (k, n) in enumerate(sizes) if i + 1 == len(listed) or listed[i + 1][0] != listed[i][0]]
    for out, race in zip(outs, (old, symbols(a.after_elf))):
        out[:] = [(in_order(ram, race, sizes), cars) for ram, cars in out]
    names, at = [], 0
    for k, n in sizes:
        names.append((at, k))
        at += n
    start = 0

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

    differ, runs, n = {}, {}, min(map(len, outs))     # runs: a number's address -> last tick it differed, ticks on end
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
                    d = differ.setdefault(what, [t, 0, f'{p:08X} {q:08X}', t, True, 0])
                    was, on_end = runs.get((k, i), (-2, 0))
                    runs[k, i] = t, on_end + 1 if was == t - 1 else 1
                    d[5] = max(d[5], runs[k, i][1])
                    if d[4] and not apart(k, t, i):
                        d[2] = f'in tick {t} ' + ', '.join(' '.join(o[u][k][i:i + 4].hex() for o in outs)
                                                          for u in range(max(t - 1, 0), min(t + 2, n)))
                        d[4] = False
                    d[1:4] = d[1] + 1, d[2], t
    bad = 0
    for what, (t, c, values, till, soon, on_end) in sorted(differ.items(), key=lambda q: q[1][0]):
        drawing = what.split('+')[0] in DRAWING
        soon = soon and on_end < RUN
        bad += not (drawing or soon)
        if bad <= 40:
            print(f'{what}: first in tick {t}, {values}, {c} longs in all, {on_end} ticks on end at most, till tick {till}' +
                  (' (the drawing\'s)' if drawing else ' (read a moment apart)' if soon else ' DIFFERS'))
    same = n == a.ticks and not bad
    print(f'{n} ticks of {a.course}:', 'the same' if same else 'DIFFERENT')
    return not same


if __name__ == '__main__':
    import onprime
    sys.exit(onprime.run(main, places=2))
