"""Records races and single changes to the car's memory in the running game, for tools/name_test.py
and tools/name_poke.py.

usage: name_record.py <disc cue> <out dir> <run> [...]
  desert  Desert City, Arcade, automatic, the bot driving
  dino    Dinosaur Canyon, Time Attack, manual gears, the bot driving
  crash   National Park Speedway, Arcade: full gas and long random steering, so walls, grass and cars
  start_gas, start_late, start_brake, start_fast
          Dinosaur Canyon's standing start: gas from the countdown's start; gas for its last 3 ticks;
          brake and gas from its last 10, the brake let go on GO; the brake and
          middling gas at GO, for the fast start
  poke    Dinosaur Canyon: from saved moments, one field changed and 40 ticks driven with the
          same buttons as without the change
  poke_park  the same in National Park Speedway: straight, turning, and in a slide

Each run's <out dir>/<run>.npz has a row a race tick: vars (06051600, 0x13C0 bytes), tick, buttons.
poke's file has <moment>/plain and <moment>/<change>, 40 rows each, and <moment>/before, the row they
start from. Needs a built disc, and build/bot/lines (tools/race_ml.py's).
"""
import os
import random
import struct
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
cue, out, runs = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2]), sys.argv[3:]
os.makedirs(out, exist_ok=True)
os.environ['BOT_HOME'] = os.path.join(out, f'home_{os.getpid()}')      # a fresh one: no saves
sys.path.insert(0, HERE)
import name_test  # noqa: E402
import race_ml  # noqa: E402
from fastmed import Link  # noqa: E402
from name_poke import CHANGES, changed  # noqa: E402
from race_ml import BRAKE, CAR, COUNTDOWN, GAS, LEFT, RIGHT, TICK  # noqa: E402

VARS, SIZE = 0x06051600, 0x13C0
DINO, PARK, DESERT = 1, 3, 4
RACE_PHASE = 0x06054929


class Run:
    def __init__(self, k):
        self.k, self.vars, self.ticks, self.buttons = k, [], [], []

    def step(self, b):
        """A race tick with the buttons held, read a frame after its tick word changes."""
        self.k.tick(int(b), TICK, 2, 60, [])
        self.k.frames(1, int(b))
        self.vars.append(self.k.read(VARS, SIZE))
        self.ticks.append(self.k.u16(TICK))
        self.buttons.append(int(b))
        return self.vars[-1]

    def save(self, name):
        np.savez_compressed(os.path.join(out, name + '.npz'), vars=rows(self.vars),
                            tick=np.array(self.ticks, np.uint32), buttons=np.array(self.buttons, np.uint32))
        print(f'{name}: {len(self.vars)} rows, tick steps {sorted(set(np.diff(self.ticks).tolist()))}', flush=True)


def rows(blocks):
    return np.array([np.frombuffer(b, np.uint8) for b in blocks])


class Bot:
    def __init__(self, k, course, gearbox):
        line = race_ml.Line(os.path.join(ROOT, 'build', 'bot', 'lines', race_ml.COURSES[course] + '.csv'))
        self.k, self.manual = k, gearbox == 'mt'
        self.drv = race_ml.Driver(line, race_ml.Plan(line.total), gearbox)

    def car(self):
        return race_ml.Car(self.k.read(CAR, 0x200), 1, 0)

    def buttons(self):
        c = self.car()
        return self.drv.base(c) | (self.drv.on_revs(c) if self.manual else 0)

    def drive(self, run, n):
        for _ in range(n):
            b = self.buttons()
            run.step(b)
            self.drv.observe(self.car(), b)


def bot_race(k, name, course, gearbox, mode, n):
    race_ml.to_race(k, course, gearbox, mode, True)
    run = Run(k)
    Bot(k, course, gearbox).drive(run, n)
    run.save(name)


def crash(k, name):
    race_ml.to_race(k, PARK, 'at', 'arcade', True)
    run, r = Run(k), random.Random(1)
    while len(run.vars) < 2500:
        steer = r.choice((0, LEFT, RIGHT))
        for _ in range(r.randrange(10, 70)):
            run.step(GAS | steer)
    run.save(name)


def start(k, name):
    race_ml.to_race(k, DINO, 'at', 'arcade', True, menus_only=True)
    while k.u8(RACE_PHASE) not in (3, 4) or not k.u16(COUNTDOWN):
        k.frames(1)
    run = Run(k)
    while len(run.vars) < 400:
        left = k.u16(COUNTDOWN)
        gas, brake = {'start_gas': (999, 0), 'start_late': (3, 0), 'start_brake': (10, 10), 'start_fast': (35, 22)}[name]
        run.step((GAS if left <= gas else 0) | (BRAKE if 0 < left <= brake else 0))
    run.save(name)


def change_all(k, run, data, moment, held):
    """Every change at this moment, then back to it."""
    before = run.vars[-1]
    k.save(0)
    data[f'{moment}/before'] = rows([before])
    for change in ('plain', *CHANGES):
        k.load(0)
        if change != 'plain':
            for at, new in changed(before, change):
                k.write(at, new)
                assert k.read(at, len(new)) == new, change
        one = Run(k)
        for _ in range(40):
            one.step(held)
        data[f'{moment}/{change}'] = rows(one.vars)
    k.load(0)


def save_changes(name, data):
    np.savez_compressed(os.path.join(out, name + '.npz'), **data)
    print(f'{name}: {len(CHANGES)} changes at {[m[:-7] for m in data if m.endswith("/before")]}', flush=True)


def poke(k, name):
    race_ml.to_race(k, DINO, 'at', 'ta', True)
    run, bot, data = Run(k), Bot(k, DINO, 'at'), {}
    for moment, (ticks, held) in {'straight': (300, None), 'left': (60, GAS | LEFT), 'right': (120, GAS | RIGHT)}.items():
        bot.drive(run, ticks)
        for _ in range(8 if held else 0):
            run.step(held)
        change_all(k, run, data, moment, GAS if held is None else held)
    save_changes(name, data)


def poke_park(k, name):
    """As crash drives, at the first tick that is each of these."""
    race_ml.to_race(k, PARK, 'at', 'arcade', True)
    run, r, data = Run(k), random.Random(1), {}

    def car(field):
        return int(getattr(name_test.Car(rows(run.vars[-1:]), CAR), field)[0])
    moments = {
        'slide': lambda: abs(car('REAR_SLIP')) > 0x1000 and not car('SCRAPE_TICKS') and not car('IMPACT_TICKS'),
        'straight': lambda: abs(car('WHEEL_STEER')) < 100 and car('KMH') > 100 and not car('SCRAPE_TICKS'),
        'turn': lambda: abs(car('WHEEL_STEER')) > 2000 and car('KMH') > 90 and abs(car('REAR_SLIP')) < 0x600
        and not car('SCRAPE_TICKS'),
    }
    while moments and len(run.vars) < 2500:
        steer = r.choice((0, LEFT, RIGHT))
        for _ in range(r.randrange(10, 70)):
            run.step(GAS | steer)
            for moment in [m for m, now in moments.items() if now()]:
                del moments[moment]
                change_all(k, run, data, moment, GAS | steer)
    save_changes(name, data)


RUNS = {
    'desert': lambda k, n: bot_race(k, n, DESERT, 'at', 'arcade', 2500),
    'dino': lambda k, n: bot_race(k, n, DINO, 'mt', 'ta', 2500),
    'crash': crash, 'start_gas': start, 'start_late': start, 'start_brake': start, 'start_fast': start,
    'poke': poke, 'poke_park': poke_park,
}
if __name__ == '__main__':
    for name in runs:
        link = Link(cue, os.path.join(out, 'med_' + name))
        try:
            RUNS[name](link, name)
        finally:
            link.quit()
