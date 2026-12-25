"""The driving bot's learner: works out a fast Time Attack race on a course, tick by tick, in Mednafen
on this PC, and keeps the race's own recording as the course's ghost (docs/bot.md, The learner).

usage: race_ml.py <disc cue> <course 0-4> <out dir> [--workers N] [--laps N] [--passes N]
                  [--horizon TICKS] [--step TICKS] [--gearbox at|mt|h] [--mode ta|arcade]
                  [--before COURSE[@LAUNCH[@GEARBOX]]:BUTTONS ...] [--full] [--line FILE]
                  [--seed FILE] [--no-search]

How it learns. The race is a fixed function of the buttons pressed on each tick (docs/bot.md,
Determinism), so it can be searched from saved states:

- A driver (class Driver) follows a racing line with the pad: it steers at a point further along
  the line, holds the gas unless the line slows for a corner, and shifts on the revs. Decent
  everywhere, good nowhere. Or, from a seed (--seed, a player's lap from tools/human_seed.py), it
  presses the buttons the player pressed at the point of their lap nearest the car, steering and
  using the pedals itself only where the car is well off what the player's car did there.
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
from fastmed import Link, START, DOWN, UP, A, C, B, LEFT, RIGHT  # noqa: E402
import main_syms  # noqa: E402
import menu_syms  # noqa: E402
import prog_syms  # noqa: E402
import race_syms  # noqa: E402

COURSES = ['t7', 'dino', 'sea', 'np', 'desert']

# Where things are in the programs as built now, so the disc has to be this build's; PLAIN_CCE=1 for CCE's own disc.
PLAIN = bool(os.environ.get('PLAIN_CCE'))
PROGRAM = 0x06019A21 if PLAIN else main_syms.at('program_number') + 1
TITLE_STATE, SCREEN, MENU_CURSOR = (a if PLAIN else menu_syms.at(a) for a in (0x060418A2, 0x0604236A, 0x06052CA4))
COURSE = 0x002FC22F
RACE_STATE, PLAYER_REC, RACE_LAPS, PLACE, CAR, COUNTDOWN, KEY_CONFIG = (
    (0x06054926, 0x06051CB0, 0x06051CB4, 0x06051F54, 0x0605224C, 0x060520BA, 0x0605273C) if PLAIN else
    map(race_syms.var, ('RACE_STATE', 'PLAYER_RECORD', 'RACE_LAPS', 'RACE_PLACE', 'CARS', 'START_COUNTDOWN', 'KEY_CONFIGS')))
# PLACE counts from 1; COUNTDOWN is the standing start's, ticks to GO (a word)
RACING, GOAL = 1, 3                         # race states; any other end of racing is the time running out
PROMPT_YES = 0x0603C3D2 if PLAIN else prog_syms.at('name', 'replay_chosen')                     # the records' REPLAY?: 1 YES, 0 NO
DRONES, DRONE_SLOT, CAR_SLOTS = 0x060FC000, 0x200, range(10, 30)   # the cars near the player: x, z at +0, +8
# a word the game's loop counts up once a pass: a race tick. It is in the crash screen (tools/crash.py), on our disc only,
# and moves with the length of the version text there: its .elf, from make disc, has the place
CRASH_ELF = os.path.join(ROOT, 'build', 'crash', 'crash.elf')
TICK = (0x06019182 if PLAIN else race_syms.elf_labels(CRASH_ELF)['_last_beat'] + 2 if os.path.exists(CRASH_ELF) else
        main_syms.at('crash_screen') + 0x77E)
TICK_WIDTH = 2
RECORDING, RECORDING_SIZE = 0x00200000, 12288

GAS, BRAKE = B, C                           # TYPE A
SHIFT_UP, SHIFT_DOWN = fastmed.R, fastmed.L  # TYPE A, the manual gearbox
GEARBOX = 0x002FC3A7                        # the car screen's AT / MT choice: 1 MT
CAR_CURSOR = 0x002FC230                     # the car screen's cursor, DOWN from 0 Hornet to 7 Balance
STEER, PEDALS = LEFT | RIGHT, GAS | BRAKE
# --gearbox h: the manual gearbox with an H gate, a button for each gear (1st to 4th on X, Y, Z and R),
# TYPE A's pedals and steering otherwise. The race takes it from P1's KEY CONFIG, put in at the race's
# first tick (H_GATE_CONFIG over +0x14: shift up, shift down (none: an H gate), gas, brake, gears 1-4,
# right, left, as game pad word masks). The user drops from 4th to 1st in a tick to start a slide on
# Dinosaur Canyon; TYPE A's shifts take four ticks for it, and the car slows on the way.
H_GATE = [fastmed.X, fastmed.Y, fastmed.Z, fastmed.R]
H_GATE_CONFIG = struct.pack('>10H', 0, 0, 0x0100, 0x0600, 0x0040, 0x0020, 0x0010, 0x0080, 0x8000, 0x4000)

# Where to search (drive_race): a bin is settled once SETTLE searches in a row there kept the plan,
# and the policy then drives through it with no search, unless the lap loses LOSS ticks or more on the
# best lap over WINDOW bins (those bins are searched again, and the next FORCE steps), it's the
# lap's turn to check it again (one CHUNK of bins in every RECHECK, a different one each lap), another
# car is close (Car.in_traffic), or the car is sliding wider than SLIP_WILD.
SETTLE, LOSS, WINDOW, FORCE, CHUNK, RECHECK = 1, 3, 25, 10, 8, 4
SLIP_WILD = 4000                            # a slip angle (+0x68) past any slide the laps use: search
# A try that ends with the car sliding past SLIP_RISK is about to spin or hit the wall after its
# horizon: on Dinosaur Canyon the slip went past 4,500 just before each crash. Its score loses
# SLIP_RISK_COST units for each unit of slip over (5,000 costs 30 units, about 0.4 s).
SLIP_RISK, SLIP_RISK_COST = 3500, 0.02
# Learnt speed caps (Plan.learn_cap): a crash is a drop of KNOCK km/h or more in a tick with no car
# close; the APPROACH ticks before it get caps CAP_STEP under the speed the car had, never under
# CAP_FLOOR. The driver slows for a cap ahead braking BRAKING km/h squared a unit (the user's turn 3
# slide shed 323 -> 276 in about 30 units, 940).
KNOCK, APPROACH, CAP_STEP, CAP_FLOOR, BRAKING = 12, 45, 10, 100, 800
# Under SLOW_KMH (a standing start, or stopped by a crash) it always searches, and the plan's pedals
# other than the gas don't apply: on Dinosaur Canyon a car stopped against a wall sat in a bin
# whose plan held the brake, and drove on there with no search until the time ran out.
SLOW_KMH = 80
SMOOTH = 5                                  # ticks a learnt line is smoothed over (lap_line)
# A seeded driver (Driver.seeded) presses the seed's buttons, and its own where the car points more
# than SEED_STEER (65536ths of a turn) off the seed's car, is SEED_KMH off its speed (the pedals) or
# SEED_GEAR_KMH (the gears). A shift shows in the car a tick after it's pressed, so a pick two gears away
# is two shifts SEED_SHIFT_GAP ticks apart.
SEED_STEER, SEED_KMH, SEED_GEAR_KMH, SEED_SHIFT_GAP = 1200, 25, 40, 2


# --- the car ------------------------------------------------------------------------------------

class Car:
    __slots__ = ('x', 'z', 'yaw', 'kmh', 'slip', 'steer', 'rpm', 'gear', 'race', 'lap', 'place', 'others')

    def __init__(self, block, race, lap, place=0, others=()):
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
        self.place = place
        self.others = others        # (x, z) of the other cars nearby

    def in_traffic(self):
        """Another car within TRAFFIC_AHEAD units ahead or TRAFFIC_BESIDE beside or behind, inside
        TRAFFIC_WIDE across."""
        h = -self.yaw * math.pi / 32768
        fx, fz = math.sin(h), math.cos(h)
        for x, z in self.others:
            dx, dz = x - self.x, z - self.z
            along, across = dx * fx + dz * fz, dx * fz - dz * fx
            if dx * dx + dz * dz < 1:
                continue                # the player's own car, listed with the rest
            if -TRAFFIC_BESIDE < along < TRAFFIC_AHEAD and abs(across) < TRAFFIC_WIDE:
                return True
        return False


TRAFFIC_AHEAD, TRAFFIC_BESIDE, TRAFFIC_WIDE = 45, 8, 12


# --- the racing line ----------------------------------------------------------------------------

class Line:
    """A lap as points (x, z in units) with a speed at each, and the distance along it. A seed
    (tools/human_seed.py) also has, at each point, the buttons the lap pressed there (the pedals and
    steering, link bits), the gear picked, and the car's yaw."""

    def __init__(self, path):
        rows = list(csv.reader(open(path)))
        head, rows = rows[0], rows[1:]
        a = np.array([[float(r[0]), float(r[1]), float(r[2])] for r in rows])
        self.x, self.z, self.kmh = a[:, 0] / 65536, a[:, 1] / 65536, a[:, 2]
        self.n = len(a)
        seg = np.hypot(np.roll(self.x, -1) - self.x, np.roll(self.z, -1) - self.z)
        self.cum = np.concatenate([[0], np.cumsum(seg[:-1])])
        self.total = float(seg.sum())
        self.top = float(np.percentile(self.kmh, 90))
        self.seeded = 'buttons' in head
        if self.seeded:
            col = {name: n for n, name in enumerate(head)}
            self.buttons = [int(r[col['buttons']]) for r in rows]
            self.gear = [int(r[col['gear']]) for r in rows]
            self.yaw = [int(r[col['yaw']]) for r in rows]
            # where the lap's car pointed against the driver's aim at each point (Driver.seeded)
            self.aim = []
            for i in range(self.n):
                t = self.at(self.cum[i] + Driver.LOOK + self.kmh[i] / Driver.LOOK_KMH)
                self.aim.append(signed16(angle16(self.x[t] - self.x[i], self.z[t] - self.z[i]) + self.yaw[i]))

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
    'brake-long': (KEEP, BRAKE, KEEP),
    'coast-long': (KEEP, 0, KEEP),
}
# Moves tried for longer than a step (ticks); only a step's worth is kept, the rest is the try's
# look at where it leads. A step of brake followed by the policy's gas tells nothing about a corner
# that needs braking for half a second: on Dinosaur Canyon every try spun in the same corners.
LONG = {'brake-long': 12, 'coast-long': 12}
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
    line, the same bins on every lap. With them, what the search knows of each bin: how many times
    in a row a search there kept the plan (settled), the best lap's time to reach it (ticks into the
    lap, best_profile), and a speed cap learnt from crashes (caps, km/h; see learn_cap)."""
    BIN = 4.0

    def __init__(self, total):
        self.total = total
        self.n = int(math.ceil(total / self.BIN))
        self.parts = [[None] * self.n for _ in range(3)]
        self.settled = [0] * self.n
        self.best_profile = [None] * self.n
        self.best_lap = None
        self.caps = [None] * self.n

    def learn_cap(self, approach):
        """A crash: the car came in too fast. approach is [(s, km/h)] for the ticks before it; each bin
        it crossed gets a cap CAP_STEP under the speed it had there, if that's lower than its cap, and
        loses the plan's pedals."""
        for sv, kv in approach:
            k = self.bin(sv)
            cap = int(kv) - CAP_STEP
            if self.caps[k] is None or cap < self.caps[k]:
                self.caps[k] = max(CAP_FLOOR, cap)
            self.parts[1][k] = None         # the cap decides the pedals here now, and the search
            self.settled[k] = 0             # looks again (a learnt gas had the car crash on past it)

    def cap_ahead(self, s, kmh):
        """The fastest the car may go now and still slow to every cap ahead, braking BRAKING
        (km/h squared a unit of distance)."""
        best = 999
        reach = kmh * kmh / BRAKING + self.BIN
        k0 = self.bin(s)
        d = -((s % self.total) - k0 * self.BIN)
        k = k0
        while d <= reach:
            cap = self.caps[k]
            if cap is not None:
                best = min(best, math.sqrt(cap * cap + BRAKING * max(0.0, d)))
            k = (k + 1) % self.n
            d += self.BIN
        return best

    def bin(self, s):
        return int((s % self.total) // self.BIN) % self.n

    def bins(self, s0, s1):
        """The bins the car crossed going from s0 to s1 (distances along the line, unwrapped). When
        the car's nearest point on the line went back (wide in a corner, or knocked back), only the
        bin it's in."""
        if s1 <= s0:
            return [self.bin(s1)]
        k0, k1 = self.bin(s0), self.bin(s1)
        return list(range(k0, k1 + 1)) if k1 >= k0 else list(range(k0, self.n)) + list(range(0, k1 + 1))

    def get(self, s):
        k = self.bin(s)
        return tuple(p[k] for p in self.parts)

    def write(self, move, s0, s1):
        """Put the move into the bins the car crossed from s0 to s1."""
        bins = self.bins(s0, s1)
        for part, value in zip(self.parts, MOVES.get(move) or FULL_MOVES[move]):
            if value != KEEP:
                for k in bins:
                    part[k] = value

    def empty(self, s0, s1):
        return all(p[k] is None for p in self.parts for k in self.bins(s0, s1))

    def used(self):
        return sum(1 for k in range(self.n) if any(p[k] is not None for p in self.parts))

    def moved(self, old, new):
        """This plan for a new line: each of its bins takes what the old bin at the same place held.
        Nothing is settled on the new line, and its best lap's times are unknown."""
        p = Plan(new.total)
        p.best_lap = self.best_lap
        hint = None
        for k in range(p.n):
            i = new.at((k + 0.5) * self.BIN)
            hint = old.nearest(new.x[i], new.z[i], hint)
            j = self.bin(old.cum[hint])
            for n_part in range(3):
                p.parts[n_part][k] = self.parts[n_part][j]
            p.caps[k] = self.caps[j]
        return p

    def save(self, path):
        json.dump({'total': self.total, 'bin': self.BIN, 'parts': self.parts, 'settled': self.settled,
                   'best_profile': self.best_profile, 'best_lap': self.best_lap, 'caps': self.caps},
                  open(path, 'w'))

    @classmethod
    def load(cls, path):
        d = json.load(open(path))
        p = cls(d['total'])
        p.parts = d['parts']
        p.settled = d.get('settled', p.settled)
        p.best_profile = d.get('best_profile', p.best_profile)
        p.best_lap = d.get('best_lap')
        p.caps = d.get('caps', p.caps)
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
        self.mt = gearbox in ('mt', 'h')
        self.h_gate = gearbox == 'h'
        self.shifts = sum(H_GATE) if self.h_gate else SHIFT_UP | SHIFT_DOWN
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
        self.since_shift = 0 if buttons & self.shifts else self.since_shift + 1

    def shift(self, car, gear):
        """The buttons that take the car from its gear towards gear (0-3)."""
        if gear == car.gear or not 0 <= gear <= 3:
            return 0
        if self.h_gate:
            return H_GATE[gear]
        return SHIFT_UP if gear > car.gear else SHIFT_DOWN

    def base(self, car):
        """The driver's own buttons."""
        if self.line.seeded:
            return self.seeded(car)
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
        target = min(target, self.plan.cap_ahead(self.s, car.kmh))
        if car.kmh > target + self.BRAKE_OVER:
            b |= BRAKE
        elif car.kmh <= target + self.COAST_OVER:
            b |= GAS
        return b | self.on_revs(car)

    def on_revs(self, car):
        """A shift up or down on the revs, if one is due."""
        if self.mt and self.since_shift >= self.SHIFT_GAP:
            if car.rpm > self.UP_RPM:
                return self.shift(car, car.gear + 1)
            if car.rpm < self.DOWN_RPM:
                return self.shift(car, car.gear - 1)
        return 0

    def seeded(self, car):
        """The seed's buttons at the line point nearest the car: its pedals and steering, and shifts
        to its gear. Where the car is off the seed, the driver's own: steering towards the line while
        the car points more than SEED_STEER off where the seed's car pointed here (against the same
        aim, so a slide the seed made is no error); the gas or the brake while it is more than
        SEED_KMH slower or faster than the seed here; and the gears on the revs while it is more than
        SEED_GEAR_KMH off its speed (the grid, or after a crash)."""
        ln, i = self.line, self.idx
        b = ln.buttons[i] & (STEER | PEDALS)
        t = ln.at(self.s + self.LOOK + car.kmh / self.LOOK_KMH)
        off = signed16(angle16(ln.x[t] - car.x, ln.z[t] - car.z) + car.yaw - ln.aim[i])
        if off > SEED_STEER:
            b = (b & ~STEER) | RIGHT
        elif off < -SEED_STEER:
            b = (b & ~STEER) | LEFT
        if car.kmh < ln.kmh[i] - SEED_KMH:
            b = (b & ~PEDALS) | GAS
        elif car.kmh > ln.kmh[i] + SEED_KMH:
            b = (b & ~PEDALS) | BRAKE
        if not self.mt:
            return b
        if abs(car.kmh - ln.kmh[i]) > SEED_GEAR_KMH:
            return b | self.on_revs(car)
        if self.since_shift >= SEED_SHIFT_GAP:
            b |= self.shift(car, ln.gear[i])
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
        if pedal is not None and (car.kmh >= SLOW_KMH or pedal == GAS):
            b = (b & ~PEDALS) | pedal       # (a brake learnt at speed would hold a stopped car there)
        if gear is not None and self.mt:
            b &= ~self.shifts
            if self.since_shift >= self.SHIFT_GAP:
                if gear == 'down':
                    b |= self.shift(car, car.gear - 1)
                elif gear == 'up':
                    b |= self.shift(car, car.gear + 1)
        return b


# --- a Mednafen to try moves in -----------------------------------------------------------------

class Worker:
    SLOT = 1                    # the race's state at the current step

    def __init__(self, cue, out, start, laps_at, arcade):
        self.link = Link(cue, out)
        self.link.put(self.SLOT, start)
        self.reads = [(CAR, 0x200), (RACE_STATE, 1), (laps_at, 2), (PLACE, 1)]
        if arcade:
            self.reads += [(DRONES + k * DRONE_SLOT, 12) for k in CAR_SLOTS]

    @staticmethod
    def _car(data):
        block, race, lap, place = data[:4]
        others = [(struct.unpack_from('>i', d, 0)[0] / 65536, struct.unpack_from('>i', d, 8)[0] / 65536)
                  for d in data[4:]]
        return Car(block, race[0], struct.unpack('>H', lap)[0], place[0], others)

    def step(self, buttons):
        frames, data = self.link.tick(buttons, TICK, TICK_WIDTH, 8, self.reads)
        return self._car(data)

    def car(self):
        return self._car([self.link.read(a, n) for a, n in self.reads])

    def rollout(self, driver, car, move, length, horizon, stop_lap, hold=0):
        """From the step's state: the move for hold ticks (at least length), then the policy, for
        length + horizon ticks in all. Returns (score, the move's first length ticks of buttons)."""
        self.link.load(self.SLOT)
        drv = copy.copy(driver)
        pressed = []
        for i in range(length + horizon):
            b = drv.act(car, move if i < max(length, hold) else None)
            if i < length:
                pressed.append(b)
            car = self.step(b)
            drv.observe(car, b)
            if car.race != RACING or car.lap >= stop_lap:
                if car.race not in (RACING, GOAL):
                    return -1e6 + i, pressed        # the time ran out
                return 1e6 - i + drv.s * 1e-3, pressed
        return drv.s + 0.3 * car.kmh - SLIP_RISK_COST * max(0, abs(car.slip) - SLIP_RISK), pressed

    def commit(self, driver, buttons):
        """Play the kept buttons from the step's state and make where they lead the new step."""
        self.link.load(self.SLOT)
        drv = copy.copy(driver)
        cars, ss = [], []
        for b in buttons:
            car = self.step(b)
            drv.observe(car, b)
            cars.append(car)
            ss.append(drv.s)
        self.link.save(self.SLOT)
        return drv, cars, ss

    def cruise(self, driver, car, go_on):
        """From the step's state, the policy drives with no search while go_on(buttons, car) says so.
        Returns the driver and [(buttons, car)] for each tick; the end is the new step."""
        self.link.load(self.SLOT)
        drv = copy.copy(driver)
        ticks = []
        while True:
            b = drv.act(car)
            car = self.step(b)
            drv.observe(car, b)
            ticks.append((b, car))
            if not go_on(b, car, drv):
                break
        self.link.save(self.SLOT)
        return drv, ticks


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

def to_race(k, course, gearbox, mode, boot=True, launch=0, menus_only=False, car=0):
    """Boot (or let a race that has ended play out) and go through the menus to an Arcade or Time
    Attack race on the course, with the car (car screen order) and the gearbox (at, mt, or h: mt with H_GATE_CONFIG put in at the
    first tick of racing) and the rest as they come (Arcade: NORMAL); stop at its first tick of
    racing (menus_only: as soon as the race program starts). The records' name
    entry takes A's letters, and REPLAY? gets NO, as the
    cart bot answers them (src/bot/bot.c). Before racing begins the gas is held throughout, or with
    launch (parse_launch), while the car stands only once the standing start's COUNTDOWN is down to
    launch ticks (a rolling start keeps the gas): as the cart bot does it, so
    the race starts the same (Mednafen's pad reaches the game a tick later than the bot's buttons, so
    here it goes down a tick sooner). Returns the frame count."""
    entry = 10 if mode == 'arcade' else 11  # the main menu's ARCADE, TIME ATTACK

    def press(b, hold=4, gap=10):
        k.frames(hold, b)
        k.frames(gap, 0)

    if boot:
        k.frames(3000)
    while k.u8(PROGRAM) == 4:               # the goal, the results
        k.frames(10)
    car_done = False
    while k.u8(PROGRAM) != 4:
        p, ts, sc = k.u8(PROGRAM), k.u8(TITLE_STATE), k.u8(SCREEN)
        if p == 5:                          # records: the name, then NO at REPLAY?
            k.frames(30)
            press(RIGHT if k.u8(PROMPT_YES) == 1 else A, gap=30)
        elif p == 2:
            press(START)
        elif p == 3 and ts != 7:
            press(START)
        elif p == 3 and sc == 0 and k.u8(MENU_CURSOR) != entry:
            press(DOWN if k.u8(MENU_CURSOR) < entry else UP)
        elif p == 3 and sc == 17 and k.u8(COURSE) != course:
            press(DOWN if k.u8(COURSE) < course else UP)
        elif p == 3 and sc == 19 and not car_done:  # the car, then AT or MT
            k.frames(60)
            for _ in range(12):
                if k.u8(CAR_CURSOR) == car:
                    break
                press(DOWN if k.u8(CAR_CURSOR) < car else UP, gap=20)
            assert k.u8(CAR_CURSOR) == car, f'car {car} not reached'
            press(C)
            k.frames(40)
            if gearbox in ('mt', 'h'):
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
    ticks, brake = parse_launch(launch)
    while not menus_only and k.u8(RACE_STATE) != 1:
        if ticks:
            standing = struct.unpack('>i', k.read(CAR + 0x34, 4))[0] == 0
            cd = k.u16(COUNTDOWN)
            b = GAS if not standing or cd <= ticks + 1 else 0
            if brake and standing and 2 <= cd <= ticks + 1:
                b |= BRAKE
            frames += k.tick(b, TICK, TICK_WIDTH, 8, [])[0]
        else:
            frames = k.frames(1, GAS)
    if gearbox == 'h' and not menus_only:
        k.write(KEY_CONFIG + 0x14, H_GATE_CONFIG)
    return frames


def parse_launch(launch):
    """A launch (--launch): the ticks before GO the gas goes down (0: held throughout), and with a b
    after them, the brake goes down with it and is let go on GO, as the user started Dinosaur Canyon.
    On its Arcade grid, 38b had the car at 110 km/h a second after GO, 38 at 35."""
    s = str(launch)
    return int(s.rstrip('b') or 0), s.endswith('b')


# --- the search ---------------------------------------------------------------------------------

def learn(args):
    os.makedirs(args.out, exist_ok=True)
    start_path = os.path.join(args.out, 'start.state')
    meta_path = os.path.join(args.out, 'start.txt')
    if not os.path.exists(start_path):
        k = Link(args.cue, os.path.join(args.out, 'setup'))
        try:
            boot = True
            for spec in args.before:        # the races won first, played blind
                race, path = spec.split(':', 1)
                race = race.split('@')
                course, launch = int(race[0]), race[1] if len(race) > 1 else '0'
                to_race(k, course, race[2] if len(race) > 2 else args.gearbox, args.mode, boot, launch)
                boot = False
                for b in np.load(path):
                    k.tick(int(b), TICK, TICK_WIDTH, 8, [])
                place, race = k.u8(PLACE), k.u8(RACE_STATE)
                print(f'played {path}: race state {race}, place {place}', flush=True)
                if race != GOAL or place != 1:
                    sys.exit(f'{path} did not win from here')
            to_race(k, args.course, args.gearbox, args.mode, boot, args.launch)
            laps_at = k.u32(PLAYER_REC) + 8
            k.save(0)
            open(start_path, 'wb').write(k.get(0))
            open(meta_path, 'w').write(f'{laps_at:08X} {k.u16(RACE_LAPS)} {args.gearbox} {args.mode} '
                                       f'{args.launch}\n')
        finally:
            k.quit()
    if args.setup_only:
        return
    start = open(start_path, 'rb').read()
    laps_at, race_laps, gearbox, *rest = open(meta_path).read().split()
    mode, launch = (rest + ['ta', '0'])[0], (rest + ['ta', '0'])[1]
    if (gearbox, mode, launch) != (args.gearbox, args.mode, args.launch):
        sys.exit(f'{start_path} is for {gearbox} {mode} launch {launch}')
    laps_at, race_laps = int(laps_at, 16), int(race_laps)
    stop_lap = min(race_laps, args.laps) if args.laps else 99     # 99: on to the goal
    print(f'race of {race_laps} laps; driving ' + (f'to lap {stop_lap}' if args.laps else 'to the goal'), flush=True)

    line_path = args.seed or args.line or os.path.join(ROOT, 'build', 'bot', 'lines', COURSES[args.course] + '.csv')
    line = Line(line_path)
    if args.seed and not line.seeded:
        sys.exit(f'{args.seed} has no buttons: not a seed (tools/human_seed.py)')
    plan = Plan(line.total)
    first = 0                               # carry on from the last pass's line and plan
    while os.path.exists(os.path.join(args.out, f'pass{first}', 'plan.json')):
        first += 1
    if first:
        last = os.path.join(args.out, f'pass{first - 1}')
        for line_name, plan_name in (('line_next.csv', 'plan_next.json'), ('line.csv', 'plan.json')):
            if os.path.exists(os.path.join(last, plan_name)) and (
                    os.path.exists(os.path.join(last, line_name)) or plan_name == 'plan.json'):
                if os.path.exists(os.path.join(last, line_name)):
                    line_path = os.path.join(last, line_name)
                    line = Line(line_path)
                plan = Plan.load(os.path.join(last, plan_name))
                print(f'line {line_path}; plan {os.path.join(last, plan_name)}: {plan.used()} of {plan.n} bins',
                      flush=True)
                break
    workers = parallel(lambda n: Worker(args.cue, os.path.join(args.out, f'w{n}'), start, laps_at,
                                        args.mode == 'arcade'), list(range(args.workers)))
    try:
        for p in range(first, first + args.passes):
            out = os.path.join(args.out, f'pass{p}')
            os.makedirs(out, exist_ok=True)
            with open(line_path) as f, open(os.path.join(out, 'line.csv'), 'w') as g:
                g.write(f.read())
            trace, laps = drive_race(args, workers, line, plan, p, stop_lap, start)
            if args.relearn_line:
                new = lap_line(trace, laps, os.path.join(out, 'line_next.csv'), line.seeded)
                if new:
                    line_path, old = new, line
                    line = Line(line_path)
                    plan = plan.moved(old, line)
                    plan.save(os.path.join(out, 'plan_next.json'))
                    print(f'next line {line_path}: {line.total:.0f} units', flush=True)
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
    if args.gearbox == 'at':
        names = [m for m in names if m not in ('down', 'hold', 'up')]
    for w in workers:
        w.link.put(w.SLOT, start)
        w.link.load(w.SLOT)
    car = workers[0].car()
    drv = Driver(line, plan, args.gearbox)
    drv.observe(car, 0)
    buttons, trace, kept_moves = [], [], {}
    lap_ticks = {car.lap: 0}
    best_parts = copy.deepcopy(plan.parts)
    profile = [None] * plan.n               # this lap: ticks into it on first reaching each bin
    at = {'bin': plan.bin(drv.s), 'forced': 0, 'lap': n * 100 + car.lap, 'searched': 0, 'cruised': 0}
    t0 = time.time()
    idle = queue.Queue()
    for w in workers:
        idle.put(w)
    say(f'pass {n}: plan {plan.used()} of {plan.n} bins, {sum(1 for v in plan.settled if v >= SETTLE)} settled')

    recent = []                             # (s, km/h) of the last APPROACH ticks

    def record(b, c, s):
        """Keep a tick: its buttons, the car, the laps, and the time this lap took to reach each bin.
        Returns True when the lap has lost LOSS ticks or more on the best lap over the last WINDOW
        bins; those bins are then searched again next lap, and the next FORCE steps now."""
        nonlocal profile, best_parts
        buttons.append(b)
        trace.append((c.x, c.z, c.yaw, c.kmh, c.slip, c.steer, c.rpm, c.gear, c.lap, b))
        if recent and recent[-1][1] - c.kmh >= KNOCK and not c.in_traffic():
            plan.learn_cap(recent)
            say(f'crash at tick {len(buttons)}, s {s:.0f}, {recent[-1][1]} -> {c.kmh} km/h: caps from '
                f'{recent[0][1]} km/h back', show=False)
        recent.append((s, c.kmh))
        del recent[:-APPROACH]
        if c.lap not in lap_ticks:
            lap_ticks[c.lap] = len(buttons)
            msg = f'lap {c.lap} at tick {len(buttons)}'
            if c.lap - 1 in lap_ticks:
                took = (len(buttons) - lap_ticks[c.lap - 1]) / 30
                msg += f': lap {c.lap - 1} took {took:.2f} s'
                # the plan goes on from its best lap: the changes of a lap slower by more than LOSS
                # ticks are dropped. The race's first lap starts from the grid, unlike the rest, so
                # it isn't compared.
                if c.lap - 1 == 0:
                    pass
                elif args.mode == 'arcade':  # laps differ by the traffic in them: no going back
                    if plan.best_lap is None or took <= plan.best_lap:
                        plan.best_lap, plan.best_profile = took, list(profile)
                    best_parts = copy.deepcopy(plan.parts)
                elif plan.best_lap is None or took <= plan.best_lap:
                    plan.best_lap, best_parts = took, copy.deepcopy(plan.parts)
                    plan.best_profile = list(profile)
                elif took * 30 <= plan.best_lap * 30 + LOSS:
                    best_parts = copy.deepcopy(plan.parts)
                else:
                    plan.parts = copy.deepcopy(best_parts)
                    msg += f', slower than {plan.best_lap:.2f}: back to that lap\'s plan'
            say(msg + f', place {c.place} ({time.time() - t0:.0f} s, plan {plan.used()} bins, searched {at["searched"]} '
                f'ticks, cruised {at["cruised"]})')
            profile = [None] * plan.n
            at['lap'] += 1
        k = plan.bin(s)
        if k == at['bin']:
            return False
        at['bin'] = k
        if profile[k] is not None:
            return False
        profile[k] = len(buttons) - lap_ticks[max(lap_ticks)]
        kb = (k - WINDOW) % plan.n
        best = plan.best_profile
        if best[k] is None or best[kb] is None or profile[kb] is None:
            return False
        if (profile[k] - best[k]) - (profile[kb] - best[kb]) < LOSS:
            return False
        for j in range(WINDOW + 1):
            plan.settled[(kb + j) % plan.n] = 0
        at['forced'] = FORCE
        return True

    def need_search(k, c):
        """Search here: the bin isn't settled, the lap has just lost time, another car is close, or
        it's this lap's turn to check this stretch again (a CHUNK of bins in every RECHECK, a
        different one each lap)."""
        if args.no_search:
            return False
        return (at['forced'] > 0 or plan.settled[k] < SETTLE or (k // CHUNK + at['lap']) % RECHECK == 0
                or c.in_traffic() or abs(c.slip) > SLIP_WILD or c.kmh < SLOW_KMH)

    def go_on(b, c, d):
        losing = record(b, c, d.s)
        return not losing and c.race == RACING and c.lap < stop_lap and not need_search(plan.bin(d.s), c)

    while car.race == RACING and car.lap < stop_lap:
        if not need_search(plan.bin(drv.s), car):
            # known ground: the policy drives on one Mednafen, the others take its state after
            drv, ticks = workers[0].cruise(drv, car, go_on)
            car = ticks[-1][1]
            at['cruised'] += len(ticks)
            state = workers[0].link.get(Worker.SLOT)
            parallel(lambda w: w.link.put(w.SLOT, state), workers[1:])
            say(f'tick {len(buttons):5d} s {drv.s:8.1f} {car.kmh:3d} km/h gear {car.gear} cruise {len(ticks)} ticks '
                f'{time.time() - t0:6.0f} s', show=False)
            continue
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
            elif m in LONG:
                if car.kmh >= SLOW_KMH:
                    tries.append(m)
            elif drv.act(car, MOVES.get(m) or FULL_MOVES[m]) != here:
                tries.append(m)

        def job(m):
            w = idle.get()
            try:
                return w.rollout(drv, car, MOVES.get(m) or FULL_MOVES[m], args.step, args.horizon, stop_lap,
                                 LONG.get(m, 0))
            finally:
                idle.put(w)

        results = dict(zip(tries, parallel(job, tries)))
        best = max(tries, key=lambda m: (results[m][0], m == 'plan'))
        if results[best][0] < results['plan'][0] + args.margin:
            best = 'plan'                   # not worth changing what was learnt
        kept = results[best][1]
        commits = parallel(lambda w: w.commit(drv, kept), workers)
        s0 = drv.s
        drv, cars, ss = commits[0]
        for c in commits[1:]:
            if (c[1][-1].x, c[1][-1].z, c[1][-1].kmh) != (cars[-1].x, cars[-1].z, cars[-1].kmh):
                sys.exit('the Mednafens went different ways: the race is not the same in each')
        bins = plan.bins(s0, drv.s)
        if len(bins) > 1:
            bins = bins[:-1]                # the car's bin now is the next step's to search
        if best == 'plan':
            for k in bins:
                plan.settled[k] += 1
        else:
            plan.write(best, s0, drv.s)
            for k in bins:
                plan.settled[k] = 0
        if at['forced']:
            at['forced'] -= 1
        kept_moves[best] = kept_moves.get(best, 0) + 1
        at['searched'] += len(kept)
        for b, c, sv in zip(kept, cars, ss):
            record(b, c, sv)
        car = cars[-1]
        say(f'tick {len(buttons):5d} s {drv.s:8.1f} {car.kmh:3d} km/h gear {car.gear} {best:6s} '
            f'{results[best][0]:9.1f} (plan {results["plan"][0]:9.1f}, {len(tries)} tries) {time.time() - t0:6.0f} s',
            show=False)
    if plan.best_lap is not None:
        plan.parts = copy.deepcopy(best_parts)
    plan.save(os.path.join(out, 'plan.json'))
    np.save(os.path.join(out, 'buttons.npy'), np.array(buttons, np.uint16))
    np.savez(os.path.join(out, 'trace.npz'), trace=np.array(trace), laps=np.array(sorted(lap_ticks.items())))
    say(f'searched {at["searched"]} ticks, cruised {at["cruised"]}, in {time.time() - t0:.0f} s; '
        f'race state {car.race}, place {car.place}')
    say(f'pass {n} done: {len(buttons)} ticks, moves kept {kept_moves}')
    if car.race == GOAL and args.mode == 'ta':     # the race's recording is the course's ghost
        w = workers[0]
        w.link.load(w.SLOT)
        for _ in range(60):
            w.step(0)
        open(os.path.join(out, 'ghost.bin'), 'wb').write(w.link.read(RECORDING, RECORDING_SIZE))
        say(f'ghost: {os.path.join(out, "ghost.bin")}')
    return np.array(trace), sorted(lap_ticks.items())


def lap_line(trace, laps, path, seed=False):
    """The fastest full lap after the first (which starts from the grid), as a racing line: the car's
    path, a point a tick, smoothed over SMOOTH ticks, with its speed; or, for a seeded line (seed),
    as a seed of its own buttons. Returns the path written, or None with no such lap."""
    full = [(laps[i + 1][1] - laps[i][1], laps[i][1], laps[i + 1][1]) for i in range(len(laps) - 1)
            if laps[i][0] >= 1]
    if not full:
        return None
    _, a, b = min(full)
    xz = trace[a:b, :2]
    if seed:
        # a seed as tools/human_seed.py writes one, unsmoothed: on each tick, the buttons of the next
        # and the gear they leave the car in (it shows a tick after the press)
        with open(path, 'w', newline='') as f:
            w = csv.writer(f)
            w.writerow(['x', 'z', 'kmh', 'buttons', 'gear', 'yaw'])
            for t in range(a, b):
                nxt = trace[min(t + 1, len(trace) - 1)]
                gear = trace[min(t + 2, len(trace) - 1), 7]
                w.writerow([int(round(trace[t, 0] * 65536)), int(round(trace[t, 1] * 65536)), int(trace[t, 3]),
                            int(nxt[9]) & (STEER | PEDALS), int(gear), int(trace[t, 2])])
        return path
    n = len(xz)
    k = np.arange(-(SMOOTH // 2), SMOOTH // 2 + 1)
    sm = np.array([xz[(i + k) % n].mean(axis=0) for i in range(n)])
    with open(path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(['x', 'z', 'kmh'])
        for (x, z), kmh in zip(sm, trace[a:b, 3]):
            w.writerow([int(x * 65536), int(z * 65536), int(kmh)])
    return path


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
    ap.add_argument('--gearbox', default='mt', choices=['at', 'mt', 'h'],
                    help='h: the manual gearbox with an H gate, a button for each gear (H_GATE)')
    ap.add_argument('--mode', default='ta', choices=['ta', 'arcade'])
    ap.add_argument('--setup-only', action='store_true', help='make start.state and stop')
    ap.add_argument('--launch', default='0',
                    help='a standing start: the gas from this many ticks before GO (0: held throughout; '
                         'with the gas alone, Dinosaur Canyon is fastest at 38, rpm about 6,400 at GO, '
                         'wheelspin past 7,400); with a b after (30b), the brake with it until GO')
    ap.add_argument('--before', nargs='*', default=[], metavar='COURSE[@LAUNCH[@GEARBOX]]:BUTTONS',
                    help='races to win first, in order, by playing their buttons.npy, each with its launch '
                         'and gearbox (default: --gearbox)')
    ap.add_argument('--full', action='store_true', help='more moves: steering and pedals together')
    ap.add_argument('--line', help='the racing line (default: the CPU car\'s, build/bot/lines)')
    ap.add_argument('--seed', help='a lap with its buttons (tools/human_seed.py) as the racing line: the '
                                   'driver presses its buttons at each point of it, and the search '
                                   'improves on them')
    ap.add_argument('--no-search', action='store_true', help='drive the race with the plan as it is')
    ap.add_argument('--relearn-line', action='store_true',
                    help='after each pass, its fastest flying lap becomes the line (and its speeds the '
                         'driver\'s targets), the plan moved onto it')
    learn(ap.parse_args())


if __name__ == '__main__':
    main()
