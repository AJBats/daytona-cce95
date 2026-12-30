"""Racing lines for the driving bot (src/bot/): a lap of the leading CPU car on each course, recorded in
Mednafen from an Arcade race (Normal, the automatic gearbox), one point per physics tick (30 Hz).

usage: bot_lines.py <disc cue> [course ...]
  Courses: t7 dino sea np desert (all by default), in the menu's order. Writes build/bot/lines/
  <course>.csv: x, z (the course's 16.16 units) and km/h at each point, and <course>_drones.npy, every
  car's x, z and progress at every tick.

The cars are the drone table, 060FC000, 0x200 bytes a slot (x, y, z at +0, +4, +8; yaw at +0xE; the
progress along the course at +0x2C, about 108 a unit of distance, which ranks the race). Slots 10-29
hold cars, as a list ranked by progress, so a car changes slots as it passes or is passed. The leader
is the car with the most progress once the rolling start is over, followed by position from tick to
tick; its lap ends where it comes back within 3 units of where it started, more than 300 units on.
km/h is the distance a tick over 608 (the car's internal speed per km/h, docs/findings.md).
Three Seven's leader laps in 614 ticks over 1546 units. The race's clock (06051CB8) is kept at 99
throughout: the player's car stands at the start, and Sea-Side's lap outlasts the time it starts with.
"""
import csv
import math
import os
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from bot_med import Mednafen  # noqa: E402

COURSES = ['t7', 'dino', 'sea', 'np', 'desert']
DRONES, SLOT, SLOTS = 0x060FC000, 0x200, 32
CARS = slice(10, 30)                        # the slots that hold cars
COUNTDOWN = 0x06051CB8                      # the race's time left, a word in seconds
OUT = os.path.join(ROOT, 'build', 'bot', 'lines')
SAMPLES = int(os.environ.get("BOT_LINES_SAMPLES", 3600))     # ticks recorded; Sea-Side needs more
SKIP = 450                                  # ticks of rolling start and getting away


def record(cue, course):
    out = os.path.join(OUT, f'{course}_run')
    m = Mednafen(cue, out)
    try:
        m.frames(3000)
        m.hold('START', 6, 150)
        m.hold('START', 6, 350)
        m.hold('C', 6, 400)
        for _ in range(COURSES.index(course)):
            m.hold('DOWN', 6, 30)
        m.hold('C', 6, 200)
        m.hold('C', 6, 200)
        m.hold('C', 6, 60)
        m.frames(600)
        m.shot('start')
        rows = []
        for i in range(SAMPLES):
            if i % 300 == 0:                # the clock kept up, so a long lap isn't cut by TIME UP
                m.poke(COUNTDOWN, [0, 99])
            d = m.read(DRONES, SLOT * SLOTS)
            rows.append([struct.unpack_from('>3i', d, k * SLOT)[::2] + struct.unpack_from('>i', d, k * SLOT + 0x2C)
                         for k in range(SLOTS)])
            m.frames(2)
        m.shot('end')
    finally:
        m.quit()
    return np.array(rows, np.int64)             # [tick, slot, (x, z, progress)]


def lap(a):
    """The leader's lap. The table's slots 10-29 are a list ranked by progress that changes as cars
    pass, not one car each, so the car is followed from tick to tick by position: the slot nearest
    where it was (it moves under 5 units a tick)."""
    cars = a[:, CARS, :]
    k = int(np.argmax(cars[SKIP, :, 2]))
    pos = cars[SKIP, k, :2].astype(np.float64)
    vel = np.zeros(2)
    track = [cars[SKIP, k, :2]]
    run = 0.0
    for t in range(SKIP + 1, len(cars)):
        # the slot nearest where the car should be by now, so a car standing by (the player's, on
        # the grid) doesn't take its place as it goes past
        d = np.hypot(*(cars[t, :, :2] - (pos + vel)).T) / 65536
        k = int(np.argmin(d))
        if d[k] > 8:
            sys.exit(f'lost the leader at tick {t}, {run:.0f} units on')
        new = cars[t, k, :2].astype(np.float64)
        vel = new - pos
        run += np.hypot(*vel) / 65536
        pos = new
        if run > 300 and math.dist(pos / 65536, track[0] / 65536) < 3:
            return k, np.array(track)
        track.append(cars[t, k, :2])
    sys.exit(f'no lap: the leader ran {run:.0f} units without coming back')


def main():
    cue = sys.argv[1]
    os.makedirs(OUT, exist_ok=True)
    for course in sys.argv[2:] or COURSES:
        a = record(cue, course)
        np.save(os.path.join(OUT, f'{course}_drones.npy'), a)
        k, line = lap(a)
        step = np.hypot(*np.diff(line, axis=0, append=line[:1]).T)
        kmh = np.convolve(np.r_[step[-2:], step, step[:2]] / 608, np.ones(5) / 5, mode='valid')     # round the loop
        with open(os.path.join(OUT, f'{course}.csv'), 'w', newline='') as f:
            w = csv.writer(f)
            w.writerow(['x', 'z', 'kmh'])
            for (x, z), v in zip(line, kmh):
                w.writerow([int(x), int(z), int(round(v))])
        print(f'{course}: slot {k}, {len(line)} points ({len(line) / 30:.1f} s), '
              f'{step.sum() / 65536:.0f} units, {kmh.min():.0f}-{kmh.max():.0f} km/h', flush=True)


if __name__ == '__main__':
    import onprime
    onprime.run(main)
