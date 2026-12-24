"""Car benchmarks, step 1: every car flat out round a course in Time Attack, the car logged each tick.

Three Seven's Time Attack is a rolling start at about 300 km/h and nearly flat out all lap: top speed.
National Park's (course 3) is a standing start: acceleration.

usage: drag.py <disc cue> <out dir> [--course 0-4] [--cars 0-7 ...] [--gearbox at mt] [--ticks N] [--workers N]

Each run boots its own Mednafen over the fast link (tools/fastmed.py), goes through the menus to a
Time Attack race on the course with the car and gearbox (race_ml.to_race), and drives it with the
learner's driver and no plan (race_ml.Driver): it steers along the CPU car's line, holds the gas on the
straights, eases off for corners, and on the manual shifts on the revs. Writes <out>/<course>_<car>_<gearbox>.csv:
tick, x, z, km/h, rpm, gear (0-3), lap, the distance along the line, and the buttons held.

The cars in the car screen's order (docs/car_select.md): 0 Hornet, 1 Gallop, 2 Max, 3 Phoenix,
4 Oriole, 5 Magic, 6 Wolf, 7 Balance.
"""
import argparse
import csv
import os
import sys
import threading
import queue

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from fastmed import Link  # noqa: E402
import main_syms  # noqa: E402
import race_ml  # noqa: E402
from race_ml import Driver, Line, Plan, Worker, to_race, TICK_WIDTH, CAR, RACE_STATE, PLAYER_REC, PLACE  # noqa: E402

# A word that counts up once every 2 VBlanks on the plain CCE disc and on ours (race_ml's TICK, 06019182,
# is only on ours; PLAIN_CCE=1 for the plain disc). Over 1,800 frames of a race on ours both counted 900.
TICK = 0x06011F86 if race_ml.PLAIN else main_syms.at('frame_count') + 2



class DragDriver(Driver):
    """The learner's driver, but on the manual it never shifts down for low revs: an upshift at 7,600
    leaves 2nd under the learner's 5,600 and it shifted straight back, hunting between gears."""
    DOWN_RPM = 2500


CARS = ['hornet', 'gallop', 'max', 'phoenix', 'oriole', 'magic', 'wolf', 'balance']


def run(cue, out, course, car, gearbox, ticks):
    name = f'{race_ml.COURSES[course]}_{CARS[car]}_{gearbox}'
    path = os.path.join(out, name + '.csv')
    if os.path.exists(path):
        return f'{path}: there already'
    k = Link(cue, os.path.join(out, 'med', name))
    try:
        to_race(k, course, gearbox, 'ta', car=car)
        laps_at = k.u32(PLAYER_REC) + 8
        reads = [(CAR, 0x200), (RACE_STATE, 1), (laps_at, 2), (PLACE, 1)]
        line = Line(os.path.join(ROOT, 'build', 'bot', 'lines', race_ml.COURSES[course] + '.csv'))
        drv = DragDriver(line, Plan(line.total), gearbox)
        c = Worker._car([k.read(a, n) for a, n in reads])
        drv.observe(c, 0)
        rows = []
        for t in range(ticks):
            b = drv.act(c)
            _, data = k.tick(b, TICK, TICK_WIDTH, 8, reads)
            c = Worker._car(data)
            drv.observe(c, b)
            rows.append((t, f'{c.x:.2f}', f'{c.z:.2f}', c.kmh, c.rpm, c.gear, c.lap, f'{drv.s:.1f}', b))
            if c.race != race_ml.RACING:
                break
        tmp = path + '.tmp'
        with open(tmp, 'w', newline='') as f:
            w = csv.writer(f)
            w.writerow(['tick', 'x', 'z', 'kmh', 'rpm', 'gear', 'lap', 's', 'buttons'])
            w.writerows(rows)
        os.replace(tmp, path)
        top = max(r[3] for r in rows)
        return f'{name}: {len(rows)} ticks, top {top} km/h, lap {rows[-1][6]}'
    finally:
        k.quit()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cue')
    ap.add_argument('out')
    ap.add_argument('--course', type=int, default=0)
    ap.add_argument('--cars', type=int, nargs='*', default=list(range(8)))
    ap.add_argument('--gearbox', nargs='*', default=['at', 'mt'], choices=['at', 'mt'])
    ap.add_argument('--ticks', type=int, default=2400, help='ticks of racing to log (30 a second)')
    ap.add_argument('--workers', type=int, default=8)
    args = ap.parse_args()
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
                print(run(args.cue, args.out, args.course, car, gb, args.ticks), flush=True)
            except Exception as e:  # one run's failure shouldn't stop the rest
                print(f'{CARS[car]} {gb}: failed: {e!r}', flush=True)

    threads = [threading.Thread(target=worker) for _ in range(args.workers)]
    for th in threads:
        th.start()
    for th in threads:
        th.join()


if __name__ == '__main__':
    main()
