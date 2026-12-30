"""Where a race tick's time goes, function by function, on both CPUs: every instruction of a few ticks, traced in
Mednafen (tools/cpu_med.py) and followed call by call.

usage: cpu_prof.py run CUE NAME [--course t7] [--at TICKS ...] [--ticks 2] [--level 1]
         drives a race on the pad and traces --ticks ticks once it has raced each of --at ticks; build/cpu_prof/NAME_<at>.json
       cpu_prof.py show JSON [--depth 6] [--min 0.05] [--cpu m|s] [--flat]
         the call tree of each CPU, ms a tick: with all it calls, and its own
       cpu_prof.py asm JSON ROUTINE [--cpu m|s]
         that routine's instructions: how often each ran, and its cycles a time, waits for memory included
       cpu_prof.py stalls JSON [--cpu m|s] [--min 0.05]
         the single instructions that held a CPU up for longer than --min ms, and when in the tick

The programs' symbols come from build/main/main.elf and build/race/race.elf, or --elfs MAIN RACE: they have to be
the disc's own. Needs about 0.3 GB of disk for each tick while it reads it; nothing of that stays.
"""
import argparse
import bisect
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from cpu_med import CLOCK, Driver, Mednafen, race_state, symbols  # noqa: E402

OUT = os.path.join(ROOT, 'build', 'cpu_prof')
LINES = os.path.join(ROOT, 'build', 'bot_lines')
CALLS = ('JSR', 'BSR', 'BSRF')
JUMPS = ('JMP', 'BRA', 'BRAF')
SLOTTED = CALLS + JUMPS + ('RTS', 'RTE', 'BT/S', 'BF/S', 'BT.S', 'BF.S')


def names(main, race):
    """[(address, name)] of both programs, sorted: the main program's below 06028000, the race's from there."""
    a = [(v, n) for n, v in symbols(main).items() if 0x06004000 <= v < 0x06028000 and not n.startswith('.L')]
    a += [(v, n) for n, v in symbols(race).items() if 0x06028000 <= v < 0x06050000 and not n.startswith('.L')]
    return sorted(a)


class Cpu:
    """One CPU's instructions as they come, into the time of each call path."""

    def __init__(self, starts, syms, irqs):
        self.starts, self.syms, self.irqs = starts, syms, irqs
        self.stack = [[None, ()]]        # [the address it returns to, its path]
        self.own, self.runs = {}, {}
        self.t = self.path = None
        self.raw = self.base = 0        # the trace's clock starts again each field
        self.wait = None                # what the last instruction left to do: 'call', 'jump', 'rte'
        self.slot = False
        self.pc, self.ins, self.stalls = None, {}, []     # each instruction's cycles and runs; the long waits
        self.on = False                 # whether the time counts: between the first tick's start and the last's end

    def name(self, pc):
        i = bisect.bisect_right(self.starts, pc) - 1
        return self.syms[i][1] if i >= 0 and pc < 0x06050000 else ('BIOS' if pc < 0x06004000 else f'{pc:08X}')

    def step(self, t, pc, op, args=''):
        if not 0 <= t - self.raw < 1000000:
            self.base += self.raw - t
        self.raw = t
        t += self.base
        if self.on and self.t is not None and self.path is not None:
            self.own[self.path] = self.own.get(self.path, 0) + t - self.t
        if self.on and self.t is not None and self.pc is not None:
            e = self.ins[self.pc]
            e[0] += t - self.t
            e[1] += 1
            if t - self.t > 500:
                self.stalls.append([self.t, self.pc, t - self.t])
        if pc not in self.ins:
            self.ins[pc] = [0, 0, f"{op.lower()} {args.split('R0=')[0]}".strip()]
        self.pc = pc
        self.t = t
        if self.slot:                   # a delay slot: its address isn't its own
            self.slot = False
            return
        if pc in self.irqs and self.wait is None:
            self.stack.append(['rte', self.stack[-1][1] + ('interrupt: ' + self.irqs[pc],)])
            self.count()
        elif self.wait == 'rte':
            for k in range(len(self.stack) - 1, 0, -1):
                if self.stack[k][0] == 'rte':
                    del self.stack[k:]
                    break
        elif self.wait in ('call', 'jump'):
            back = next((k for k in range(len(self.stack) - 1, 0, -1) if self.stack[k][0] == pc), None)
            top, name = self.stack[-1], self.name(pc)
            if self.wait == 'call':
                if not top[1] or top[1][-1] != name:
                    top[1] = top[1] + (name,)
                self.count()
            elif back is not None:
                del self.stack[back:]
            elif not top[1] or top[1][-1] != name:
                top[1] = top[1] + (name,)
                self.count()
        elif self.wait == 'return':
            for k in range(len(self.stack) - 1, 0, -1):
                if self.stack[k][0] == pc:
                    del self.stack[k:]
                    break
            else:                       # back to a call from before the trace
                self.stack = [[None, (self.name(pc),)]]
        self.path = self.stack[-1][1]
        self.wait = None
        if op in CALLS:
            self.stack.append([pc + 4, self.stack[-1][1]])
            self.wait = 'call'
        elif op in JUMPS:
            self.wait = 'jump'
        elif op == 'RTS':
            self.wait = 'return'
        elif op == 'RTE':
            self.wait = 'rte'
        self.slot = op in SLOTTED

    def count(self):
        p = self.stack[-1][1]
        if self.on:                     # a call inside a function counts as one more run of it
            self.runs[p] = self.runs.get(p, 0) + 1


def read_trace(path, syms, main, ticks):
    """The CPUs' time over whole ticks, from one call of the race program to the one ticks later, and that time."""
    starts = [a for a, _ in syms]
    irqs = {main['vblank_in']: 'vblank_in', main['vblank_out']: 'vblank_out'}
    cpus = {'m': Cpu(starts, syms, irqs), 's': Cpu(starts, syms, {})}
    entries = []
    with open(path, errors='replace') as f:
        for line in f:
            p = line.split(None, 4)
            if len(p) < 4 or p[1] not in cpus:
                continue
            try:
                t, pc = int(p[0]), int(p[2], 16) & 0x07FFFFFF
            except ValueError:
                continue
            if pc == 0x06028000 and p[1] == 'm' and cpus['m'].wait:
                entries.append(cpus['m'].raw + cpus['m'].base)
                for c in cpus.values():
                    c.on = len(entries) <= ticks
                if len(entries) > ticks:
                    break
            cpus[p[1]].step(t, pc, p[3].upper(), p[4].strip() if len(p) > 4 else '')
    return cpus, entries


def run(a):
    main, race = symbols(a.elfs[0]), symbols(a.elfs[1])
    syms = names(*a.elfs)
    os.makedirs(OUT, exist_ok=True)
    m = Mednafen(a.cue, f'prof_{a.name}_{min(a.at)}')
    try:
        race_state(m, a.course, os.path.join(ROOT, 'build', 'scratch', 'cpu_med', 'states_' + a.name))
        driver = Driver(m, race, os.path.join(LINES, a.course + '.csv'))
        for _ in range(900):
            if m.word(race['RACE_STATE'], '>B') == 1:
                break
            m.frames(4)
        if a.level is not None:
            m.send(f'poke {race["AI_LEVEL"]:08X} {a.level:02X}', 'ok poke')
        tick = 0
        ran_to = m.word(main['frame_count'])
        for at in sorted(a.at):
            while tick < at:
                x, z, kmh = driver.step()
                m.frames(2)         # as tools/cpu_trace.py steps, so the same race
                for _ in range(18):
                    if m.word(main['frame_count']) != ran_to:
                        break
                    m.frames(1)
                ran_to = m.word(main['frame_count'])
                tick += 1
                if tick % 100 == 0:
                    print(f'  tick {tick}: {kmh} km/h, point {driver.at}', flush=True)
            out = os.path.join(OUT, f'{a.name}_{at}')
            count = lambda: m.word(main['frame_count'])
            m.shot(out + '.png')
            n = count()
            m.send(f'unified_trace {out}.txt', 'ok unified_trace')
            m.send('insn_trace_unified 3 800000000', 'ok insn_trace_unified')
            for _ in range(a.ticks * 2 + 3):
                m.frames(1)
            m.send('insn_trace_stop', 'ok insn_trace_stop')
            m.send('unified_trace_stop', 'ok unified_trace_stop')
            ran = count() - n
            tick += ran
            ran_to = count()
            cpus, entries = read_trace(out + '.txt', syms, main, a.ticks)
            if len(entries) <= a.ticks:
                raise SystemExit(f'{out}: only {len(entries)} ticks began in the trace')
            size = os.path.getsize(out + '.txt')
            os.remove(out + '.txt')
            d = {'name': a.name, 'at': at, 'ticks': a.ticks, 'ran': ran, 'kmh': kmh,
                 'ms': [(y - x) / CLOCK * 1000 for x, y in zip(entries, entries[1:])],
                 'entries': entries,
                 'ins': {c: [[pc] + v for pc, v in sorted(cpus[c].ins.items()) if v[1]] for c in cpus},
                 'stalls': {c: cpus[c].stalls for c in cpus},
                 'own': {c: [[list(k), v, cpus[c].runs.get(k, 0)] for k, v in cpus[c].own.items()] for c in cpus}}
            json.dump(d, open(out + '.json', 'w'))
            print(f'{out}.json: ticks of {", ".join(f"{x:.1f}" for x in d["ms"])} ms at {kmh} km/h ({size >> 20} MB read)', flush=True)
    finally:
        m.quit()


def show(a):
    d = json.load(open(a.json))
    ms = 1000 / CLOCK / d['ticks']
    for cpu in 'ms' if not a.cpu else a.cpu:
        print(f"{'master' if cpu == 'm' else 'slave'}, ms a tick ({sum(d['ms']) / d['ticks']:.1f}): with what it calls, own, runs")
        if a.flat:
            flat = {}
            for path, v, n in d['own'][cpu]:
                f = flat.setdefault(path[-1] if path else '(from before)', [0, 0])
                f[0] += v
                f[1] += n
            for k, (v, n) in sorted(flat.items(), key=lambda kv: -kv[1][0]):
                if v * ms >= a.min:
                    print(f'  {v * ms:7.2f} {n / d["ticks"]:8.1f}  {k}')
            continue
        tree = {}
        for path, v, n in d['own'][cpu]:
            for k in range(len(path) + 1):
                e = tree.setdefault(tuple(path[:k]), [0, 0, 0])
                e[0] += v
            e[1] += v
            e[2] += n
        kids = {}
        for p in tree:
            if p:
                kids.setdefault(p[:-1], []).append(p)

        def walk(p, depth):
            for q in sorted(kids.get(p, []), key=lambda q: -tree[q][0]):
                v, own, n = tree[q]
                if v * ms >= a.min and depth < a.depth:
                    print(f'  {v * ms:7.2f} {own * ms:7.2f} {n / d["ticks"]:7.1f}  {"  " * depth}{q[-1]}')
                    walk(q, depth + 1)
        walk((), 0)


def owner(syms, starts, pc):
    i = bisect.bisect_right(starts, pc) - 1
    return f'{syms[i][1]}+{pc - syms[i][0]:X}' if i >= 0 else f'{pc:08X}'


def asm(a):
    d = json.load(open(a.json))
    syms = names(*a.elfs)
    at = next(v for v, n in syms if n == a.routine)
    end = min(v for v, n in syms if v > at and not n.startswith(('DAT_', 'xref_')))
    for cpu in a.cpu or 'ms':
        rows = [x for x in d['ins'][cpu] if at <= x[0] < end]
        total = sum(x[1] for x in rows)
        print(f"{'master' if cpu == 'm' else 'slave'}: {total / CLOCK * 1000 / d['ticks']:.2f} ms a tick")
        for pc, cycles, n, text in rows:
            print(f'  {pc:08X} {n:6} x {cycles / n:7.1f}  {text}')


def stalls(a):
    d = json.load(open(a.json))
    syms = names(*a.elfs)
    starts = [v for v, _ in syms]
    for cpu in a.cpu or 'ms':
        print('master' if cpu == 'm' else 'slave')
        for t, pc, dt in d['stalls'][cpu]:
            if dt / CLOCK * 1000 >= a.min:
                k = bisect.bisect_right(d['entries'], t) - 1
                print(f"  tick {k}, {(t - d['entries'][k]) / CLOCK * 1000:6.2f} ms: {dt / CLOCK * 1000:5.2f} ms at {owner(syms, starts, pc)}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='what', required=True)
    r = sub.add_parser('run')
    r.add_argument('cue')
    r.add_argument('name')
    r.add_argument('--course', default='t7')
    r.add_argument('--at', type=int, nargs='+', default=[60])
    r.add_argument('--ticks', type=int, default=2)
    r.add_argument('--level', type=int, help='0 easy, 1 normal, 2 hard; the menu\'s without it')
    r.add_argument('--elfs', nargs=2, default=[os.path.join(ROOT, 'build', p, p + '.elf') for p in ('main', 'race')])
    s = sub.add_parser('show')
    s.add_argument('json')
    s.add_argument('--depth', type=int, default=6)
    s.add_argument('--min', type=float, default=0.05)
    s.add_argument('--cpu', choices='ms')
    s.add_argument('--flat', action='store_true')
    for name in ('asm', 'stalls'):
        q = sub.add_parser(name)
        q.add_argument('json')
        if name == 'asm':
            q.add_argument('routine')
        q.add_argument('--cpu', choices='ms')
        q.add_argument('--min', type=float, default=0.05)
        q.add_argument('--elfs', nargs=2, default=[os.path.join(ROOT, 'build', p, p + '.elf') for p in ('main', 'race')])
    a = ap.parse_args()
    {'run': run, 'show': show, 'asm': asm, 'stalls': stalls}[a.what](a)


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('run',), disk=1500)
