"""Every stage of every race tick on both CPUs, timed over whole laps on a trace disc (make disc TRACE=1).

usage: cpu_trace.py run CUE NAME [--course t7] [--ticks 1200] [--level 1] [--place 15] [--shots]
         races on the pad in Mednafen (tools/cpu_med.py) from GO on, reads the CPUs' rings as it goes:
         build/cpu_trace/NAME.json with the stamps in NAME.bin (1 MB a lap), and the report of `show`
         --bare: the same race with nothing stamped, on any disc: only the late ticks, to see that the trace costs none
       cpu_trace.py show JSON [--worst 5] [--stages build/trace/stages.json]
       cpu_trace.py line JSON TICK [LAST]
         what each CPU did when in those ticks, side by side
       cpu_trace.py compare JSON JSON
         the second's stages less the first's

A tick is from the end of one wait_frame to the end of the next: two fields at 30 fps, three when it came late. Its
time goes to the innermost stage running. Work and waits are always apart: `wait` stages (the frame's end, one CPU
on the other) and the slave between two jobs are no work. The interrupts' time is a stage of its own.

The two CPUs' timers don't start together. In each tick the slave's is set so that no job starts before the master
has handed it over, and the one that waited least starts at once.
"""
import argparse
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
OUT = os.path.join(ROOT, 'build', 'cpu_trace')
RINGS, RING = 0x002C8000, 0x8000
MS = 128 / 28636.36         # a count of the timer
FIELD = 1000 / 59.94


class Lane:
    """One CPU's stamps, as they come, into the stretches of time each stage had: [start, end, the stages open]."""

    def __init__(self, stages, first):
        self.clock = [n for n, (label, _) in enumerate(stages) if label == 'timer_start'][0]
        self.first = first
        self.at, self.raw = None, bytearray()
        self.t = self.last = self.done = 0
        self.open = []
        self.spans, self.marks = [], []         # marks: (time, stage, 1 at its end)

    def feed(self, ring, pointer):
        now = pointer - self.first
        if self.at is None:
            self.at = now
            return
        while self.at != now:
            self.raw += ring[self.at:self.at + 4]
            self.at = (self.at + 4) % RING
        self.decode()

    def decode(self):
        """The stamps of raw not read yet."""
        while self.done < len(self.raw):
            code, frc = struct.unpack_from('>HH', self.raw, self.done)
            self.done += 4
            stage, end = code >> 1, code & 1
            before = self.t
            self.t += frc if stage == self.clock and end else (frc - self.last) & 0xFFFF
            self.last = frc
            if self.t > before:
                self.spans.append((before, self.t, tuple(self.open)))
            if end:
                if stage in self.open:
                    while self.open.pop() != stage:
                        pass
            else:
                self.open.append(stage)
            self.marks.append((self.t, stage, end))


def ticks(stages, master, slave, notes):
    """A row a tick: its length and each stage's own time on each CPU, in ms."""
    number = {label: n for n, (label, _) in enumerate(stages)}
    ends = [t for t, s, e in master.marks if s == number['wait_frame'] and e]
    jobs = {n for n, (_, kind) in enumerate(stages) if kind == 'job'}
    posts = [t for t, s, e in master.marks if s == number['run_on_slave'] and e]
    begins = [t for t, s, e in slave.marks if s in jobs and not e]
    # the rings are read from the same moment, but a job may have been handed over just before it: the shift that
    # makes the gaps between jobs agree best
    def misfit(k):
        pairs = list(zip(posts[max(0, -k):], begins[max(0, k):]))[:200]
        d = sorted(b - a for a, b in pairs)
        return d[len(d) * 3 // 4] - d[len(d) // 4]
    k = min(range(-3, 4), key=misfit)
    pairs = list(zip(posts[max(0, -k):], begins[max(0, k):]))
    if abs(len(posts) - len(begins)) > 6:
        print(f'  {len(posts)} jobs handed over and {len(begins)} begun: some job is no stage', file=sys.stderr)
    # the slave's clock against the master's, tick by tick
    shift, at = [], 0
    for a, b in zip(ends, ends[1:]):
        gaps = []
        while at < len(pairs) and pairs[at][0] <= b:
            if pairs[at][0] > a:
                gaps.append(pairs[at][1] - pairs[at][0])
            at += 1
        shift.append(min(gaps) if gaps else (shift[-1] if shift else 0))
    rows = []
    mi = si = done = 0
    starts = [t for t, s, e in master.marks if s == number['wait_frame'] and not e]
    lanes = master, slave
    lanes[0].shift, lanes[0].ticks = shift, ends
    for i, (a, b) in enumerate(zip(ends, ends[1:])):
        row = {'ms': (b - a) * MS, 'm': {}, 's': {}, 'note': notes[i] if i < len(notes) else None}
        for lane, own, lo, hi in ((master, row['m'], a, b), (slave, row['s'], a + shift[i], b + shift[i])):
            j = mi if lane is master else si
            while j < len(lane.spans) and lane.spans[j][1] <= lo:
                j += 1
            if lane is master:
                mi = j
            else:
                si = j
            while j < len(lane.spans) and lane.spans[j][0] < hi:
                x, y, path = lane.spans[j]
                label = '+'.join(stages[n][0] for n in name_of(path, stages))
                own[label] = own.get(label, 0) + (min(y, hi) - max(x, lo)) * MS
                j += 1
        while done < len(starts) and starts[done] <= a:
            done += 1
        row['done'] = (starts[done] - a) * MS if done < len(starts) else row['ms']
        # the slave, before the master is done: standing, and at last tick's job still
        lo, hi, first = a + shift[i], a + shift[i] + row['done'] / MS, True
        row['idle'] = row['over'] = 0
        for x, y, path in slave.spans[si:]:
            if x >= hi:
                break
            if y <= lo:
                continue
            if any(n in jobs for n in path):
                if first and x < lo + 1:
                    row['over'] = (y - lo) * MS
            else:
                row['idle'] += (min(y, hi) - max(x, lo)) * MS
                first = first and y - x < 20
        rows.append(row)
    return rows


def name_of(path, stages):
    """The innermost stage, after the slave's job if it is in one. timer_start's time goes to what called it."""
    path = [n for n in path if stages[n][1] != 'clock']
    if not path:
        return []
    job = [n for n in path[:-1] if stages[n][1] == 'job']
    return job[-1:] + path[-1:]


def split(row, cpu, kind):
    """(work, wait) of a CPU's tick; kind: each label's."""
    work = wait = 0
    for label, v in row[cpu].items():
        last = label.split('+')[-1]
        if (cpu == 's' and not label) or kind.get(last) == 'wait':
            wait += v
        else:
            work += v
    return work, wait


def run(a):
    from cpu_med import Driver, Mednafen, race_state, symbols
    built = json.load(open(a.stages))
    stages, places = built['stages'], built['at']
    race = symbols(os.path.join(a.elfs, 'race', 'race.elf'))
    os.makedirs(OUT, exist_ok=True)
    out = os.path.join(OUT, a.name)
    m = Mednafen(a.cue, 'trace_' + a.name)
    try:
        race_state(m, a.course, os.path.join(ROOT, 'build', 'scratch', 'cpu_med', 'states_' + a.name), a.skill)
        print('  difficulty', m.word(0x002FC39A, '>B'), flush=True)
        driver = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', a.course + '.csv'))
        for _ in range(900):
            if m.word(race['RACE_STATE'], '>B') == 1:
                break
            m.frames(4)
        if a.level is not None:
            m.send(f'poke {race["AI_LEVEL"]:08X} {a.level:02X}', 'ok poke')
        if not a.bare:
            m.send(f'poke {places["trace_on"]:08X} 00 00 00 01', 'ok poke')
        lanes = [Lane(stages, RINGS), Lane(stages, RINGS + RING)]
        notes, fields = [], []
        arcade = race.get('ARCADE_AI')          # its last 4 bytes: spin_wait, in_view, found, ahead
        count = symbols(os.path.join(a.elfs, 'main', 'main.elf'))['frame_count']
        ticks_run = m.word(count)
        while m.word(count) == ticks_run:       # from a tick's first field on: read later in the tick, a late one would not show
            m.frames(1)
        ticks_run = m.word(count)

        def collect():
            if a.bare:
                return
            c = m.read(places['trace_contexts'], 108)
            rings = m.read(RINGS, 2 * RING)
            for k, lane in enumerate(lanes):
                lane.feed(rings[k * RING:(k + 1) * RING], struct.unpack_from('>I', c, k * 104)[0])
        collect()
        for tick in range(a.ticks):
            x, z, kmh = driver.step()
            if arcade:
                view, _, ahead = m.read(arcade + 13, 3)
                if a.place and ahead + 1 < a.place:
                    driver.hold(driver.held - {'B'})
                notes.append([driver.at, kmh, ahead + 1, view])
            else:
                notes.append([driver.at, kmh])
            m.frames(2)
            n = 2
            while m.word(count) == ticks_run and n < 20:
                m.frames(1)
                n += 1
            ticks_run = m.word(count)
            fields.append(n)
            if tick % 20 == 19:
                collect()
            if tick % 200 == 0:
                print(f'  tick {tick}: {kmh} km/h, point {driver.at} of {len(driver.line)}; place, cars in view {notes[-1][2:]}', flush=True)
                if a.shots:
                    m.shot(f'{out}_{tick}.png')
        collect()
    finally:
        m.quit()
    late = [i for i, n in enumerate(fields) if n > 2]
    print(f'{a.name}: {len(late)} of {a.ticks} ticks late, in the emulator\'s count of fields: {late}')
    if a.bare:
        print('the longest tick, in fields:', max(fields))
        print('place, cars in view there:', [notes[i][2:] for i in late])
        return
    json.dump({'name': a.name, 'course': a.course, 'stages': stages, 'fields': fields, 'notes': notes,
               'stamps': [len(lane.raw) for lane in lanes]}, open(out + '.json', 'w'))
    open(out + '.bin', 'wb').write(b''.join(lane.raw for lane in lanes))
    report(load(out + '.json'), a.worst)


def load(path):
    """A run with its `ticks` worked out, and its two lanes."""
    d = json.load(open(path))
    raw = open(path[:-5] + '.bin', 'rb').read()
    n = d['stamps'][0]
    d['lanes'] = lanes = [Lane(d['stages'], 0), Lane(d['stages'], 0)]
    for lane, part in zip(lanes, (raw[:n], raw[n:])):
        lane.raw = part
        lane.decode()
    d['ticks'] = ticks(d['stages'], *lanes, d['notes'])
    return d


def line(d, first, last):
    kind = {label: k for label, k in d['stages']}
    m, s = d['lanes']
    for i in range(first, last + 1):
        a, b = m.ticks[i], m.ticks[i + 1]
        print(f"tick {i}: {(b - a) * MS:.1f} ms; ms from its start")
        events = []
        for c, lane, lo in ((0, m, a), (1, s, a + m.shift[i])):
            runs = []
            for x, y, path in lane.spans:
                if y <= lo or x >= lo + b - a:
                    continue
                names = [d['stages'][n] for n in path if d['stages'][n][1] != 'clock']
                if names and names[-1][1] == 'irq':
                    names = names[:-1]
                # the slave by job; the master by its innermost stage
                name = (names[0][0] if c else names[-1][0]) if names else ('idle' if c else 'the main loop')
                x, y = max(x, lo) - lo, min(y, lo + b - a) - lo
                if runs and runs[-1][2] == name:
                    runs[-1][1] = y
                else:
                    runs.append([x, y, name])
            events += [(x, c, y, name) for x, y, name in runs if (y - x) * MS >= 0.25]
        for x, c, y, name in sorted(events):
            still = kind.get(name) == 'wait' or name == 'idle'
            text = f"{x * MS:5.1f}-{y * MS:5.1f} {'. ' if still else ''}{name} {(y - x) * MS:.1f}"
            print('  ' + (' ' * 50 if c else '') + text)


def percentile(values, p):
    values = sorted(values)
    return values[min(len(values) - 1, int(len(values) * p))]


def report(d, worst):
    kind = {label: k for label, k in d['stages']}
    rows = d['ticks']
    n = len(rows)
    late = [r for r in rows if r['ms'] > 2.5 * FIELD]
    print(f"{d['name']} ({d['course']}): {n} ticks, {len(late)} of them late (over two fields)")
    parts = {c: [split(r, c, kind) for r in rows] for c in 'ms'}
    print(f'  ms a tick              mean   median   90%    99%    most')
    for c, who in (('m', 'master'), ('s', 'slave')):
        for i, what in enumerate(('work', 'standing')):
            v = [p[i] for p in parts[c]]
            print(f'  {who + " " + what:20} {sum(v) / n:6.2f}  {percentile(v, .5):6.2f} {percentile(v, .9):6.2f} '
                  f'{percentile(v, .99):6.2f} {max(v):6.2f}')
    for key, what in (('done', 'master done after'), ('idle', 'slave idle till then'), ('over', "last tick's job till")):
        v = [r[key] for r in rows]
        print(f'  {what:20} {sum(v) / n:6.2f}  {percentile(v, .5):6.2f} {percentile(v, .9):6.2f} {percentile(v, .99):6.2f} '
              f'{max(v):6.2f}')
    if rows[0]['note'] and len(rows[0]['note']) > 3:
        print('  by the cars the player has in view: ticks, late, ms of master work, done after, slave work, idle')
        for lo in range(0, 40, 4):
            some = [i for i, r in enumerate(rows) if lo <= r['note'][3] < lo + 4]
            if some:
                of = lambda f: sum(f(i) for i in some) / len(some)
                print(f"    {lo:2} to {lo + 3:2}: {len(some):5} {sum(rows[i]['ms'] > 2.5 * FIELD for i in some):4} "
                      f"{of(lambda i: parts['m'][i][0]):6.2f} {of(lambda i: rows[i]['done']):6.2f} "
                      f"{of(lambda i: parts['s'][i][0]):6.2f} {of(lambda i: rows[i]['idle']):6.2f}")
    for i, r in enumerate(rows):
        if r in late[:20]:
            print(f"    late: tick {i}: master done after {r['done']:.1f}, {r['m'].get('wait_slave', 0):.1f} of it "
                  f"waiting for the slave; slave at last tick's job till {r['over']:.1f}, idle {r['idle']:.1f}")
    top = sorted(range(n), key=lambda i: -parts['m'][i][0])[:max(1, n // 20)]
    for c, who in (('m', 'master'), ('s', 'slave')):
        labels = {k for r in rows for k in r[c]}
        mean = {k: sum(r[c].get(k, 0) for r in rows) / n for k in labels}
        heavy = {k: sum(rows[i][c].get(k, 0) for i in top) / len(top) for k in labels}
        print(f'  {who}: ms a tick, all ticks | the twentieth where the master works most')
        for k in sorted(labels, key=lambda k: -heavy[k]):
            if max(mean[k], heavy[k]) >= 0.05:
                last = k.split('+')[-1]
                what = ('idle' if c == 's' else 'the main loop') if not k else k
                print(f'    {mean[k]:6.2f} | {heavy[k]:6.2f}  {what}{"  (wait)" if kind.get(last) == "wait" else ""}')
    print('  the ticks where the master works most:')
    for i in top[:worst]:
        r = rows[i]
        print(f"    tick {i}: {r['ms']:.1f} ms; master {parts['m'][i][0]:.1f} work; slave {parts['s'][i][0]:.1f} work, "
              f"{parts['s'][i][1]:.1f} idle; point, km/h, place, cars in view {r['note']}")


def compare(a, b):
    a, b = (load(p) for p in (a, b))
    for c, who in (('m', 'master'), ('s', 'slave')):
        mean = [{k: sum(r[c].get(k, 0) for r in d['ticks']) / len(d['ticks']) for r in d['ticks'] for k in r[c]}
                for d in (a, b)]
        print(f'{who}, ms a tick: {a["name"]}, {b["name"]}, the difference')
        for k in sorted(set(mean[0]) | set(mean[1]), key=lambda k: -abs(mean[1].get(k, 0) - mean[0].get(k, 0))):
            x, y = mean[0].get(k, 0), mean[1].get(k, 0)
            if abs(y - x) >= 0.02:
                print(f'  {x:6.2f} {y:6.2f} {y - x:+6.2f}  {k or ("idle" if c == "s" else "the main loop")}')


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='what', required=True)
    r = sub.add_parser('run')
    r.add_argument('cue')
    r.add_argument('name')
    r.add_argument('--course', default='t7')
    r.add_argument('--ticks', type=int, default=1200)
    r.add_argument('--skill', type=int, help='Options > DIFFICULTY before the race loads: 0 to 2, 3 the arcade\'s cars')
    r.add_argument('--level', type=int, help='0 easy, 1 normal, 2 hard; the menu\'s without it')
    r.add_argument('--place', type=int, help='stay in the pack: no gas while the player is in a better place than this')
    r.add_argument('--bare', action='store_true')
    r.add_argument('--shots', action='store_true')
    r.add_argument('--elfs', default=os.path.join(ROOT, 'build'))
    r.add_argument('--stages', default=os.path.join(ROOT, 'build', 'trace', 'stages.json'))
    s = sub.add_parser('show')
    s.add_argument('json')
    for p in (r, s):
        p.add_argument('--worst', type=int, default=5)
    t = sub.add_parser('line')
    t.add_argument('json')
    t.add_argument('first', type=int)
    t.add_argument('last', type=int, nargs='?')
    c = sub.add_parser('compare')
    c.add_argument('json', nargs=2)
    a = ap.parse_args()
    if a.what == 'run':
        run(a)
    elif a.what == 'show':
        report(load(a.json), a.worst)
    elif a.what == 'line':
        line(load(a.json), a.first, a.last or a.first)
    else:
        compare(*a.json)


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('run',))
