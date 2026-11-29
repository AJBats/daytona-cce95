"""The driving bot's learner: works out a fast Time Attack race on a course, tick by tick, in Mednafen
on this PC, and keeps the race's own recording as the course's ghost (docs/bot.md, The learner).

usage: race_ml.py <disc cue> <course 0-4> <out dir> [--workers N] [--laps N] [--passes N]
                  [--horizon TICKS] [--step TICKS] [--gearbox at|mt] [--full] [--line FILE]

How it learns. The race is a fixed function of the buttons pressed on each tick (docs/bot.md,
Determinism), so it can be searched from saved states:

- A driver (class Driver) follows a racing line with the pad: it steers at a point further along
  the line, holds the gas unless the line slows for a corner, and shifts on the revs. Decent
  everywhere, good nowhere.
- A plan (class Plan) is what has been learnt, by place on the course: in bins of a few units along
  the line, overrides of the driver's steering (left, right), pedals (coast, brake, brake with the
  gas held, gas) and gearbox (down a gear, stay in it). The driver with the plan is the policy.
- Rollouts improve the plan. Every --step ticks, from the race's current state, each move (MOVES:
  keep the plan, drop it, or override one of the three) is tried for --step ticks, then the policy
  drives on for --horizon ticks, and the try scores the distance covered along the line plus a
  little for the speed it ends with. The best move is kept: its buttons are played, and it is
  written into the plan where the car went during it.
- Laps repeat, so the next lap at the same place starts from what this one learnt; and each pass
  (--passes) drives the race again from its start with the plan the last one left.

Nothing here knows a course: the same search runs from the CPU car's line (build/bot/lines,
tools/bot_lines.py) on every course.

Mednafen runs as several instances (--workers) over the fast link (tools/fastmed.py), each trying
some of the moves; they stay in step by playing the kept buttons from the same state, and a check
that they all end up in the same place is made after every step.

Writes <out>/start.state (the race's first tick of racing) and, for each pass, <out>/pass<N>/:
buttons.npy (a word a tick from the first tick of racing, the link's bit order), trace.npz (the
car on each tick), plan.json, log.txt, and ghost.bin once the race reaches the goal: the race's
recording (12,288 bytes from 00200000) for tools/ghost_put.py.
"""
import argparse
import copy
import csv
import json
import math
import os
import queue
import struct
import sys
import threading
import time

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import fastmed  # noqa: E402
from fastmed import Link, START, DOWN, UP, C, B, LEFT, RIGHT  # noqa: E402

COURSES = ['t7', 'dino', 'sea', 'np', 'desert']

PROGRAM, TITLE_STATE, SCREEN = 0x06019A21, 0x060418A2, 0x0604236A
MENU_CURSOR, COURSE = 0x06052CA4, 0x002FC22F
RACE_STATE, PLAYER_REC, RACE_LAPS = 0x06054926, 0x06051CB0, 0x06051CB4
CAR = 0x0605224C
TICK, TICK_WIDTH = 0x06019182, 2            # a word the game's loop counts up once a pass: a race tick
RECORDING, RECORDING_SIZE = 0x00200000, 12288

GAS, BRAKE = B, C                           # TYPE A
SHIFT_UP, SHIFT_DOWN = fastmed.R, fastmed.L  # TYPE A, the manual gearbox
GEARBOX = 0x002FC3A7                        # the car screen's AT / MT choice: 1 MT
STEER, PEDALS = LEFT | RIGHT, GAS | BRAKE


# --- the car ------------------------------------------------------------------------------------

class Car:
    __slots__ = ('x', 'z', 'yaw', 'kmh', 'slip', 'steer', 'rpm', 'gear', 'race', 'lap')

    def __init__(self, block, race, lap):
        self.x = struct.unpack_from('>i', block, 0)[0] / 65536
        self.z = struct.unpack_from('>i', block, 8)[0] / 65536
        self.yaw = struct.unpack_from('>H', block, 0x0E)[0]
        self.kmh = struct.unpack_from('>i', block, 0x34)[0]
        self.slip = struct.unpack_from('>i', block, 0x68)[0]
        self.steer = struct.unpack_from('>i', block, 0x78)[0]
        self.rpm = struct.unpack_from('>i', block, 0xD0)[0]
        self.gear = struct.unpack_from('>h', block, 0x17A)[0]
        self.race = race
        self.lap = lap


# --- the racing line ----------------------------------------------------------------------------

class Line:
    """A lap as points (x, z in units) with a speed at each, and the distance along it."""

    def __init__(self, path):
        rows = list(csv.reader(open(path)))[1:]
        a = np.array([[float(r[0]), float(r[1]), float(r[2])] for r in rows])
        self.x, self.z, self.kmh = a[:, 0] / 65536, a[:, 1] / 65536, a[:, 2]
        self.n = len(a)
        seg = np.hypot(np.roll(self.x, -1) - self.x, np.roll(self.z, -1) - self.z)
        self.cum = np.concatenate([[0], np.cumsum(seg[:-1])])
        self.total = float(seg.sum())
        self.top = float(np.percentile(self.kmh, 90))

    def nearest(self, x, z, hint):
        if hint is not None:
            k = (np.arange(hint - 8, hint + 48)) % self.n
            d = (self.x[k] - x) ** 2 + (self.z[k] - z) ** 2
            j = int(np.argmin(d))
            if d[j] < 12 * 12:
                return int(k[j])
        return int(np.argmin((self.x - x) ** 2 + (self.z - z) ** 2))

    def at(self, s):
        """The point index at distance s along the line (s may run past a lap)."""
        return int(np.searchsorted(self.cum, s % self.total, 'right') - 1) % self.n


def angle16(dx, dz):
    """The angle of (dx, dz) from +z towards +x, in 65536ths of a turn (the car's yaw is minus its heading)."""
    return int(math.atan2(dx, dz) * 32768 / math.pi) & 0xFFFF


def signed16(v):
    v &= 0xFFFF
    return v - 65536 if v >= 32768 else v


# --- what has been learnt -----------------------------------------------------------------------

KEEP, CLEAR = 'keep', None                  # a move's part: leave the plan, or empty it

# name -> (steering, pedals, gearbox): each a value to put in the plan, KEEP or CLEAR
MOVES = {
    'plan': (KEEP, KEEP, KEEP),
    'plain': (CLEAR, CLEAR, CLEAR),
    'coast': (KEEP, 0, KEEP),
    'brake': (KEEP, BRAKE, KEEP),
    'slide': (KEEP, GAS | BRAKE, KEEP),
    'gas': (KEEP, GAS, KEEP),
    'left': (LEFT, KEEP, KEEP),
    'right': (RIGHT, KEEP, KEEP),
    'down': (KEEP, KEEP, 'down'),
    'hold': (KEEP, KEEP, 'hold'),
    'up': (KEEP, KEEP, 'up'),
}
FULL_MOVES = {
    'straight': (0, KEEP, KEEP),
    'free': (CLEAR, KEEP, KEEP),
    'left-slide': (LEFT, GAS | BRAKE, KEEP),
    'right-slide': (RIGHT, GAS | BRAKE, KEEP),
    'left-brake': (LEFT, BRAKE, KEEP),
    'right-brake': (RIGHT, BRAKE, KEEP),
}


class Plan:
    """Overrides of the driver's steering, pedals and gearbox, by place: bins of BIN units along the
    line, the same bins on every lap."""
    BIN = 4.0

    def __init__(self, total):
        self.total = total
        self.n = int(math.ceil(total / self.BIN))
        self.parts = [[None] * self.n for _ in range(3)]

    def bin(self, s):
        return int((s % self.total) // self.BIN) % self.n

    def get(self, s):
        k = self.bin(s)
        return tuple(p[k] for p in self.parts)

    def write(self, move, s0, s1):
        """Put the move into the bins the car crossed from s0 to s1."""
        k0, k1 = self.bin(s0), self.bin(s1)
        bins = range(k0, k1 + 1) if k1 >= k0 else list(range(k0, self.n)) + list(range(0, k1 + 1))
        for part, value in zip(self.parts, MOVES.get(move) or FULL_MOVES[move]):
            if value != KEEP:
                for k in bins:
                    part[k] = value

    def empty(self, s0, s1):
        k0, k1 = self.bin(s0), self.bin(s1)
        bins = range(k0, k1 + 1) if k1 >= k0 else list(range(k0, self.n)) + list(range(0, k1 + 1))
        return all(p[k] is None for p in self.parts for k in bins)

    def used(self):
        return sum(1 for k in range(self.n) if any(p[k] is not None for p in self.parts))

    def save(self, path):
        json.dump({'total': self.total, 'bin': self.BIN, 'parts': self.parts}, open(path, 'w'))

    @classmethod
    def load(cls, path):
        d = json.load(open(path))
        p = cls(d['total'])
        p.parts = d['parts']
        return p


# --- the driver ---------------------------------------------------------------------------------

class Driver:
    DEAD = 300                  # 65536ths of a turn
    LOOK = 15.0                 # units ahead to steer at, plus kmh / LOOK_KMH
    LOOK_KMH = 12.0
    SPEED_PCT = 1.05
    COAST_OVER, BRAKE_OVER = 5, 20
    UP_RPM, DOWN_RPM = 7600, 5600       # 3rd tops out near 7,800 rpm (264 km/h), short of 8,200
    SHIFT_GAP = 8               # ticks between shifts

    def __init__(self, line, plan, gearbox):
        self.line = line
        self.plan = plan
        self.mt = gearbox == 'mt'
        self.idx = None         # the line point nearest the car
        self.s = 0.0            # the distance along the line, unwrapped over laps
        self.since_shift = 99

    def observe(self, car, buttons):
        """Follow the car along the line after a tick (with the buttons that were held in it)."""
        i = self.line.nearest(car.x, car.z, self.idx)
        if self.idx is None:
            self.s = float(self.line.cum[i])
        else:
            d = float(self.line.cum[i] - self.line.cum[self.idx])
            if d < -self.line.total / 2:
                d += self.line.total
            elif d > self.line.total / 2:
                d -= self.line.total
            self.s += d
        self.idx = i
        self.since_shift = 0 if buttons & (SHIFT_UP | SHIFT_DOWN) else self.since_shift + 1

    def base(self, car):
        """The driver's own buttons."""
        ln = self.line
        b = 0
        t = ln.at(self.s + self.LOOK + car.kmh / self.LOOK_KMH)
        err = signed16(angle16(ln.x[t] - car.x, ln.z[t] - car.z) + car.yaw)
        if err > self.DEAD:
            b |= RIGHT
        elif err < -self.DEAD:
            b |= LEFT
        t = ln.at(self.s + 25 + car.kmh / 8)
        target = ln.kmh[t] * self.SPEED_PCT if ln.kmh[t] < ln.top * 0.93 else 999
        if car.kmh > target + self.BRAKE_OVER:
            b |= BRAKE
        elif car.kmh <= target + self.COAST_OVER:
            b |= GAS
        if self.mt and self.since_shift >= self.SHIFT_GAP:
            if car.rpm > self.UP_RPM and car.gear < 3:
                b |= SHIFT_UP
            elif car.rpm < self.DOWN_RPM and car.gear > 0:
                b |= SHIFT_DOWN
        return b

    def act(self, car, move=None):
        """The buttons for this tick: the driver's, with the plan's overrides here, or the move's."""
        b = self.base(car)
        parts = list(self.plan.get(self.s))
        if move is not None:
            for n, value in enumerate(move):
                if value != KEEP:
                    parts[n] = value
        steer, pedal, gear = parts
        if steer is not None:
            b = (b & ~STEER) | steer
        if pedal is not None:
            b = (b & ~PEDALS) | pedal
        if gear is not None and self.mt:
            b &= ~(SHIFT_UP | SHIFT_DOWN)
            if self.since_shift >= self.SHIFT_GAP:
                if gear == 'down' and car.gear > 0:
                    b |= SHIFT_DOWN
                elif gear == 'up' and car.gear < 3:
                    b |= SHIFT_UP
        return b


# --- a Mednafen to try moves in -----------------------------------------------------------------

class Worker:
    SLOT = 1                    # the race's state at the current step

    def __init__(self, cue, out, start, laps_at):
        self.link = Link(cue, out)
        self.link.put(self.SLOT, start)
        self.reads = [(CAR, 0x200), (RACE_STATE, 1), (laps_at, 2)]

    def step(self, buttons):
        frames, (block, race, lap) = self.link.tick(buttons, TICK, TICK_WIDTH, 8, self.reads)
        return Car(block, race[0], struct.unpack('>H', lap)[0])

    def car(self):
        block, race, lap = (self.link.read(a, n) for a, n in self.reads)
        return Car(block, race[0], struct.unpack('>H', lap)[0])

    def rollout(self, driver, car, move, length, horizon, stop_lap):
        """From the step's state: the move for length ticks, then the policy for horizon ticks.
        Returns (score, the move's buttons)."""
        self.link.load(self.SLOT)
        drv = copy.copy(driver)
        pressed = []
        for i in range(length + horizon):
            b = drv.act(car, move if i < length else None)
            if i < length:
                pressed.append(b)
            car = self.step(b)
            drv.observe(car, b)
            if car.race != 1 or car.lap >= stop_lap:
                return 1e6 - i + drv.s * 1e-3, pressed
        return drv.s + 0.3 * car.kmh, pressed

    def commit(self, driver, buttons):
        """Play the kept buttons from the step's state and make where they lead the new step."""
        self.link.load(self.SLOT)
        drv = copy.copy(driver)
        cars = []
        for b in buttons:
            car = self.step(b)
            drv.observe(car, b)
            cars.append(car)
        self.link.save(self.SLOT)
        return drv, cars


def parallel(fn, items):
    out = [None] * len(items)

    def run(n):
        out[n] = fn(items[n])

    threads = [threading.Thread(target=run, args=(n,)) for n in range(len(items))]
    for th in threads:
        th.start()
    for th in threads:
        th.join()
    return out


# --- setting up the race ------------------------------------------------------------------------

def to_race(k, course, gearbox):
    """Boot and go through the menus to a Time Attack race on the course, with the gearbox; stop at
    its first tick of racing. Returns the frame count."""
    def press(b, hold=4, gap=10):
        k.frames(hold, b)
        k.frames(gap, 0)

    k.frames(3000)
    car_done = False
    while k.u8(PROGRAM) != 4:
        p, ts, sc = k.u8(PROGRAM), k.u8(TITLE_STATE), k.u8(SCREEN)
        if p == 2:
            press(START)
        elif p == 3 and ts != 7:
            press(START)
        elif p == 3 and sc == 0 and k.u8(MENU_CURSOR) != 11:
            press(DOWN if k.u8(MENU_CURSOR) < 11 else UP)
        elif p == 3 and sc == 17 and k.u8(COURSE) != course:
            press(DOWN if k.u8(COURSE) < course else UP)
        elif p == 3 and sc == 19 and not car_done:  # the car, then AT or MT
            k.frames(60)
            press(C)
            k.frames(40)
            if gearbox == 'mt':
                press(DOWN)
                k.frames(40)
                assert k.u8(GEARBOX) == 1, 'MT not chosen'
            press(C)
            car_done = True
        elif p == 3:
            press(C)
        else:
            k.frames(10)
    frames = 0
    while k.u8(RACE_STATE) != 1:
        frames = k.frames(1, GAS)
    return frames


# --- the search ---------------------------------------------------------------------------------

def learn(args):
    os.makedirs(args.out, exist_ok=True)
    start_path = os.path.join(args.out, 'start.state')
    meta_path = os.path.join(args.out, 'start.txt')
    if not os.path.exists(start_path):
        k = Link(args.cue, os.path.join(args.out, 'setup'))
        try:
            to_race(k, args.course, args.gearbox)
            laps_at = k.u32(PLAYER_REC) + 8
            k.save(0)
            open(start_path, 'wb').write(k.get(0))
            open(meta_path, 'w').write(f'{laps_at:08X} {k.u16(RACE_LAPS)} {args.gearbox}\n')
        finally:
            k.quit()
    start = open(start_path, 'rb').read()
    laps_at, race_laps, gearbox = open(meta_path).read().split()
    if gearbox != args.gearbox:
        sys.exit(f'{start_path} has the {gearbox} gearbox')
    laps_at, race_laps = int(laps_at, 16), int(race_laps)
    stop_lap = min(race_laps, args.laps) if args.laps else 99     # 99: on to the goal
    print(f'race of {race_laps} laps; driving ' + (f'to lap {stop_lap}' if args.laps else 'to the goal'), flush=True)

    line = Line(args.line or os.path.join(ROOT, 'build', 'bot', 'lines', COURSES[args.course] + '.csv'))
    plan = Plan(line.total)
    first = 0                               # carry on from the last pass's plan
    while os.path.exists(os.path.join(args.out, f'pass{first}', 'plan.json')):
        first += 1
    if first:
        path = os.path.join(args.out, f'pass{first - 1}', 'plan.json')
        plan = Plan.load(path)
        print(f'plan from {path}: {plan.used()} of {plan.n} bins', flush=True)
    workers = parallel(lambda n: Worker(args.cue, os.path.join(args.out, f'w{n}'), start, laps_at),
                       list(range(args.workers)))
    try:
        for p in range(first, first + args.passes):
            drive_race(args, workers, line, plan, p, stop_lap, start)
    finally:
        for w in workers:
            w.link.quit()


def drive_race(args, workers, line, plan, n, stop_lap, start):
    out = os.path.join(args.out, f'pass{n}')
    os.makedirs(out, exist_ok=True)
    log = open(os.path.join(out, 'log.txt'), 'w')

    def say(msg, show=True):
        log.write(msg + '\n')
        log.flush()
        if show:
            print(msg, flush=True)

    names = list(MOVES) + (list(FULL_MOVES) if args.full else [])
    if args.gearbox != 'mt':
        names = [m for m in names if m not in ('down', 'hold', 'up')]
    for w in workers:
        w.link.put(w.SLOT, start)
        w.link.load(w.SLOT)
    car = workers[0].car()
    drv = Driver(line, plan, args.gearbox)
    drv.observe(car, 0)
    buttons, trace, kept_moves = [], [], {}
    lap_ticks = {car.lap: 0}
    best_lap, best_parts = None, copy.deepcopy(plan.parts)
    t0 = time.time()
    idle = queue.Queue()
    for w in workers:
        idle.put(w)
    say(f'pass {n}: plan {plan.used()} of {plan.n} bins')
    while car.race == 1 and car.lap < stop_lap:
        # the moves worth a try: not those whose first tick is the plan's own, nor dropping a plan
        # that is empty here
        here = drv.act(car)
        reach = drv.s + car.kmh * args.step / 100
        tries = ['plan']
        for m in names[1:]:
            if m == 'plain':
                if not plan.empty(drv.s, reach):
                    tries.append(m)
            elif m == 'hold':
                if car.gear < 3:            # it keeps a lower gear
                    tries.append(m)
            elif drv.act(car, MOVES.get(m) or FULL_MOVES[m]) != here:
                tries.append(m)

        def job(m):
            w = idle.get()
            try:
                return w.rollout(drv, car, MOVES.get(m) or FULL_MOVES[m], args.step, args.horizon, stop_lap)
            finally:
                idle.put(w)

        results = dict(zip(tries, parallel(job, tries)))
        best = max(tries, key=lambda m: (results[m][0], m == 'plan'))
        if results[best][0] < results['plan'][0] + args.margin:
            best = 'plan'                   # not worth changing what was learnt
        kept = results[best][1]
        commits = parallel(lambda w: w.commit(drv, kept), workers)
        s0 = drv.s
        drv, cars = commits[0]
        for c in commits[1:]:
            if (c[1][-1].x, c[1][-1].z, c[1][-1].kmh) != (cars[-1].x, cars[-1].z, cars[-1].kmh):
                sys.exit('the Mednafens went different ways: the race is not the same in each')
        if best != 'plan':
            plan.write(best, s0, drv.s)
        kept_moves[best] = kept_moves.get(best, 0) + 1
        for b, c in zip(kept, cars):
            buttons.append(b)
            trace.append((c.x, c.z, c.yaw, c.kmh, c.slip, c.steer, c.rpm, c.gear, c.lap, b))
            if c.lap not in lap_ticks:
                lap_ticks[c.lap] = len(buttons)
                msg = f'lap {c.lap} at tick {len(buttons)}'
                if c.lap - 1 in lap_ticks:
                    took = (len(buttons) - lap_ticks[c.lap - 1]) / 30
                    msg += f': lap {c.lap - 1} took {took:.2f} s'
                    # the plan goes on from its best lap: a slower lap's changes are dropped
                    if best_lap is None or took <= best_lap:
                        best_lap, best_parts = took, copy.deepcopy(plan.parts)
                    else:
                        plan.parts = copy.deepcopy(best_parts)
                        msg += f', slower than {best_lap:.2f}: back to that lap\'s plan'
                say(msg + f' ({time.time() - t0:.0f} s, plan {plan.used()} bins)')
        car = cars[-1]
        say(f'tick {len(buttons):5d} s {drv.s:8.1f} {car.kmh:3d} km/h gear {car.gear} {best:6s} '
            f'{results[best][0]:9.1f} (plan {results["plan"][0]:9.1f}, {len(tries)} tries) {time.time() - t0:6.0f} s',
            show=False)
    if best_lap is not None:
        plan.parts = copy.deepcopy(best_parts)
    plan.save(os.path.join(out, 'plan.json'))
    np.save(os.path.join(out, 'buttons.npy'), np.array(buttons, np.uint16))
    np.savez(os.path.join(out, 'trace.npz'), trace=np.array(trace), laps=np.array(sorted(lap_ticks.items())))
    say(f'pass {n} done: {len(buttons)} ticks, moves kept {kept_moves}')
    if car.race != 1:                       # the goal: the race's recording is the course's ghost
        w = workers[0]
        w.link.load(w.SLOT)
        for _ in range(60):
            w.step(0)
        open(os.path.join(out, 'ghost.bin'), 'wb').write(w.link.read(RECORDING, RECORDING_SIZE))
        say(f'ghost: {os.path.join(out, "ghost.bin")}')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cue')
    ap.add_argument('course', type=int)
    ap.add_argument('out')
    ap.add_argument('--workers', type=int, default=8)
    ap.add_argument('--laps', type=int, default=0, help='stop when the lap count reaches this (0: the whole race)')
    ap.add_argument('--passes', type=int, default=1)
    ap.add_argument('--horizon', type=int, default=45)
    ap.add_argument('--step', type=int, default=3)
    ap.add_argument('--margin', type=float, default=1.0, help='units a move must gain over the plan to be kept')
    ap.add_argument('--gearbox', default='mt')
    ap.add_argument('--full', action='store_true', help='more moves: steering and pedals together')
    ap.add_argument('--line', help='the racing line (default: the CPU car\'s, build/bot/lines)')
    learn(ap.parse_args())


if __name__ == '__main__':
    main()
