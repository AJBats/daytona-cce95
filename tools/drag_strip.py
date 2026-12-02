"""Car benchmarks, step 2: every car from a dead stop to its top speed on an endless flat straight.

usage: drag_strip.py run <disc cue> <out dir> [--cars 0-7 ...] [--gearbox at mt] [--ticks N] [--workers N]
       drag_strip.py report <plain out dir> <ours out dir>

run: the strip is Three Seven's long straight (z 144.95, x falling, height 0). Each run goes to a Time
Attack race with the car and gearbox, drives there, brakes to a stop, lines the car up and holds the gas.
Whenever the car passes x STRIP_END it is moved back STRIP_BACK units; its speed, revs and gear are not
touched. No steering. Automatic: one run. Manual: one run for each shift point in SHIFTS, all from the
same saved stop, shifting up as soon as the revs pass it. Writes <out>/<car>_at.csv and
<out>/<car>_mt<rpm>.csv: tick (30 a second, 0 when the gas goes down), distance, km/h, rpm, gear (0-3), z.

report: the times to each speed and over DIST units, the top speed and the upshifts. Manual: the shift
point that is quickest to SCORE_KMH.
"""
import argparse
import csv
import glob
import os
import queue
import re
import struct
import sys
import threading

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from fastmed import Link  # noqa: E402
from race_ml import (Driver, Line, Plan, Worker, to_race, TICK_WIDTH, CAR, RACE_STATE, PLAYER_REC, PLACE,  # noqa: E402
                     GAS, BRAKE, SHIFT_UP, SHIFT_DOWN, RACING)
from drag import CARS, TICK  # noqa: E402

STRIP_X, STRIP_Z, STRIP_YAW = 60, 144.95, 0x4000
STRIP_END, STRIP_BACK = -120, 150
SHIFTS = (6600, 6800, 7000, 7200, 7400, 7600, 7800, 8000, 8200)
TARGETS = (50, 100, 150, 200, 250, 280, 300)
SCORE_KMH = 290
DIST = 400


def fixed(v):
    return struct.pack('>i', round(v * 65536))


class Strip:
    def __init__(self, cue, out, car, gearbox):
        self.k = Link(cue, os.path.join(out, 'med', f'{CARS[car]}_{gearbox}'))
        to_race(self.k, 0, gearbox, 'ta', car=car)
        self.reads = [(CAR, 0x200), (RACE_STATE, 1), (self.k.u32(PLAYER_REC) + 8, 2), (PLACE, 1)]
        self.gearbox = gearbox

    def step(self, b):
        _, data = self.k.tick(b, TICK, TICK_WIDTH, 8, self.reads)
        c = Worker._car(data)
        assert c.race == RACING, f'the race ended (state {c.race})'
        return c

    def stop(self):
        """Drive to the strip, stop, line up, 1st gear."""
        line = Line(os.path.join(ROOT, 'build', 'bot', 'lines', 't7.csv'))
        drv = Driver(line, Plan(line.total), self.gearbox)
        c = Worker._car([self.k.read(a, n) for a, n in self.reads])
        drv.observe(c, 0)
        while not (abs(c.z - STRIP_Z) < 4 and -100 < c.x < 120):
            b = drv.act(c)
            c = self.step(b)
            drv.observe(c, b)
        still = t = 0
        while still < 60:
            b = BRAKE
            if self.gearbox == 'mt' and c.gear and c.kmh < 5 and t % 8 == 0:
                b |= SHIFT_DOWN
            if c.x < STRIP_END:
                self.k.write(CAR, fixed(c.x + STRIP_BACK))
            c = self.step(b)
            t += 1
            still = still + 1 if c.kmh == 0 and c.gear == 0 else 0
            assert t < 1500, f'never stopped: {c.kmh} km/h, gear {c.gear}'
        self.k.write(CAR, fixed(STRIP_X))
        self.k.write(CAR + 8, fixed(STRIP_Z))
        for at in (0x0E, 0x3A, 0x3E):       # the yaw drawn, and the two headings it is rebuilt from
            self.k.write(CAR + at, struct.pack('>H', STRIP_YAW))
        for _ in range(90):
            c = self.step(0)
        assert c.kmh == 0 and c.gear == 0, f'moved: {c.kmh} km/h'
        self.k.save(0)

    def launch(self, path, ticks, shift_rpm=None):
        self.k.load(0)
        c = self.step(0)
        x, dist, since, rows = c.x, 0.0, 99, []
        for t in range(ticks):
            b = GAS
            since += 1
            if shift_rpm and c.rpm > shift_rpm and c.gear < 3 and since >= 8:
                b |= SHIFT_UP
                since = 0
            c = self.step(b)
            dist += x - c.x
            x = c.x
            rows.append((t, f'{dist:.2f}', c.kmh, c.rpm, c.gear, f'{c.z:.2f}'))
            assert abs(c.z - STRIP_Z) < 3, f'off the strip: z {c.z} at tick {t}'
            if x < STRIP_END:
                self.k.write(CAR, fixed(x + STRIP_BACK))
                x += STRIP_BACK
        with open(path + '.tmp', 'w', newline='') as f:
            w = csv.writer(f)
            w.writerow(['tick', 'dist', 'kmh', 'rpm', 'gear', 'z'])
            w.writerows(rows)
        os.replace(path + '.tmp', path)
        return max(r[2] for r in rows)


def run(cue, out, car, gearbox, ticks):
    s = Strip(cue, out, car, gearbox)
    try:
        s.stop()
        tops = []
        for rpm in (SHIFTS if gearbox == 'mt' else (None,)):
            tops.append(s.launch(os.path.join(out, f'{CARS[car]}_{gearbox}{rpm or ""}.csv'), ticks, rpm))
        return f'{CARS[car]} {gearbox}: top {tops} km/h'
    finally:
        s.k.quit()


def load(path):
    with open(path) as f:
        return [{k: float(v) for k, v in r.items()} for r in csv.DictReader(f)]


def to_kmh(rows, kmh):
    return next(((r['tick'] + 1) / 30 for r in rows if r['kmh'] >= kmh), None)


def summary(rows):
    d = next(((r['tick'] + 1) / 30 for r in rows if r['dist'] >= DIST), None)
    top = max(r['kmh'] for r in rows)
    ups = [f"{int(a['gear']) + 1}>{int(b['gear']) + 1}@{int(a['kmh'])}"
           for a, b in zip(rows, rows[1:]) if b['gear'] > a['gear']]
    downs = sum(b['gear'] < a['gear'] for a, b in zip(rows, rows[1:]))
    gain = rows[-1]['kmh'] - rows[-151]['kmh']
    cells = [to_kmh(rows, t) for t in TARGETS] + [d]
    return (' '.join('   -  ' if c is None else f'{c:6.2f}' for c in cells)
            + f"  {int(top)} ({gain:+.0f}) gear {int(rows[-1]['gear']) + 1} {int(rows[-1]['rpm'])} rpm  "
            + ' '.join(ups) + (f' DOWN {downs}' if downs else ''))


def report(plain, ours):
    head = ' '.join(f'{t:6d}' for t in TARGETS) + f'   {DIST}u  top (gain, last 5 s)'
    for gb in ('at', 'mt'):
        print(f'\n== {gb} ==   seconds to km/h\n{"":19}{head}')
        for car in CARS:
            for tag, d in (('plain', plain), ('ours', ours)):
                best = None
                for p in sorted(glob.glob(os.path.join(d, f'{car}_{gb}*.csv'))):
                    rows = load(p)
                    key = to_kmh(rows, SCORE_KMH) or 999
                    if best is None or key < best[0]:
                        best = key, re.search(r'mt(\d+)', p), rows
                if best:
                    rpm = best[1].group(1) if best[1] else ''
                    print(f'{car:8} {tag:5} {rpm:4} {summary(best[2])}')


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run')
    r.add_argument('cue')
    r.add_argument('out')
    r.add_argument('--cars', type=int, nargs='*', default=list(range(8)))
    r.add_argument('--gearbox', nargs='*', default=['at', 'mt'], choices=['at', 'mt'])
    r.add_argument('--ticks', type=int, default=1500)
    r.add_argument('--workers', type=int, default=8)
    p = sub.add_parser('report')
    p.add_argument('plain')
    p.add_argument('ours')
    args = ap.parse_args()
    if args.cmd == 'report':
        return report(args.plain, args.ours)
    os.makedirs(args.out, exist_ok=True)
    jobs = queue.Queue()
    for car in args.cars:
        for gb in args.gearbox:
            jobs.put((car, gb))

    def worker():
        while True:
            try:
                car, gb = jobs.get_nowait()
            except queue.Empty:
                return
            try:
                print(run(args.cue, args.out, car, gb, args.ticks), flush=True)
            except Exception as e:  # one run's failure shouldn't stop the rest
                print(f'{CARS[car]} {gb}: failed: {e!r}', flush=True)

    threads = [threading.Thread(target=worker) for _ in range(args.workers)]
    for th in threads:
        th.start()
    for th in threads:
        th.join()


if __name__ == '__main__':
    main()
