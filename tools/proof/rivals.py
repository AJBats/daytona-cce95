"""Steps the computer's cars in CCE's order and in ours (src/race/ai/ai_early.s), and compares all of work RAM.

Each run starts from a race with computer's cars on the emulated Saturn, like drive.py's. A tick is the player's
car on random buttons in both programs, then the computer's cars. The before steps them as CCE does. The other goes
through ai_early_frame_end, as if the slave were still drawing for some of the master's cars (every fifth tick
it is done already), then ai_early_task_step for the rest. The slave's cars run before or after the master's, at random: one CPU after the other, never at the same moment.

What makes the order free is that no car's step touches another computer's car: that is looked at by itself. And
where ai_early_may has to say no, nothing may be stepped early.
"""
import gzip
import os
import random

import numpy as np

from proof import drive, race
from proof.sh2run import CPU, Stuck

COURSES = ('t7', 'dino', 'sea', 'np', 'desert')
RAM = os.path.join(race.ROOT, 'build', 'proof', 'ram_rivals')
SEEDS, TICKS = 2, 70
# The before's
AI_CARS_STEP, CAR_ROUTINE = 0x0603E14C, 'attract_ai_gate'
# The main program's, where the before has it, and the race program's variables, the same in both
RUN_ON_SLAVE, WAIT_SLAVE, SLAVE_ROUTINE, TASK_LIST = 0x06007500, 0x0600751C, 0x06005100, 0x060FFC00
FIRST, COUNT, ORDER, ORDER_END = 0x060529A8, 0x060529AC, 0x060529AE, 0x060529E0
NEXT, LEVEL, RECORD = 0x84, 0x98, 0x100         # in a computer's car
CCR, WHICH_CPU = 0xFFFFFE92, 0xFFFFFFE2
SLAVE_STACK = 0x06001000
NO = ('paused', 'debug_camera', 'restart', 'autopilot', 'attract', 'result')     # ai_early_may's flags


def keep(folder):
    """Keeps the memory of a race on each course, out of the save states <course>.mcs in folder."""
    before, _ = race.before()
    os.makedirs(RAM, exist_ok=True)
    for course in COURSES:
        path = os.path.join(folder, course + '.mcs')
        ram = drive.from_state(path)
        own = np.frombuffer(ram, 'u1', len(before), race.BASE & 0xFFFFF)
        if (own == np.frombuffer(before, 'u1')).mean() < 0.99:
            raise SystemExit(f'{path}: its race program isn\'t laid out as the before\'s, so its pointers lead elsewhere')
        if not ram[COUNT & 0xFFFFF]:
            raise SystemExit(f'{path}: no computer\'s cars')
        open(os.path.join(RAM, course + '.gz'), 'wb').write(gzip.compress(ram, 6, mtime=0))


def rams():
    return [c for c in COURSES if os.path.exists(os.path.join(RAM, c + '.gz'))]


def load(course):
    return gzip.decompress(open(os.path.join(RAM, course + '.gz'), 'rb').read())


class Pair(CPU):
    """The master CPU, and the slave when it is run: they share the memory."""
    touched = None                      # the addresses read and written, if a pair of sets
    on_purge = None                     # called when the cache is cleared, before each of the master's cars

    def rd(self, a, n):
        if self.touched:
            self.touched[0].add(a & 0x1FFFFFFF)
        return super().rd(a, n)

    def wr(self, a, n, v):
        if self.touched:
            self.touched[1].add(a & 0x1FFFFFFF)
        if a & 0xFFFFFFFF == CCR and self.on_purge:
            self.on_purge()
        super().wr(a, n, v)

    def stand_in(self, at, does):
        """does() in place of the main program's routine at an address."""
        def f(c, r):
            does()
            return c.pr
        f.count, f.end = 1, at
        self.blocks[at] = f

    def on_slave(self, at):
        kept = {k: getattr(self, k) for k in ('t', 'pr', 'gbr', 'mach', 'macl', 'q', 'm', 'on_purge')}
        r, io = self.r[:], {k: v for k, v in self.io.items() if k >= 0xFFFFFF00}
        self.on_purge = None
        self.r[:] = [0] * 15 + [SLAVE_STACK]
        self.io[WHICH_CPU] = 0x80
        super().call(at, at)
        self.io[WHICH_CPU] = 0
        self.io.update(io)
        self.r[:] = r
        for k, v in kept.items():
            setattr(self, k, v)

    def master(self, at, r4=0):
        self.r[15] = drive.STACK
        return super().call(at, r4)


def side(program, ram, where):
    s = drive.Side(program, ram, where)
    s.cpu.high[ORDER & 0xFFFFF:ORDER_END & 0xFFFFF] = ram[ORDER & 0xFFFFF:ORDER_END & 0xFFFFF]   # bytes, no pointers
    s.cpu = Pair(s.cpu.high, s.cpu.low)
    s.cpu.io[WHICH_CPU] = 0
    return s


def differs(x, y, where, ground):
    """The first place in work RAM where two sides aren't the same, or None."""
    for base, m, n in ((0x06000000, x.high, y.high), (0x00200000, x.low, y.low)):
        for i in np.nonzero(np.frombuffer(m, '>u4') != np.frombuffer(n, '>u4'))[0]:
            a = base + 4 * int(i)
            if race.BASE <= a < race.END or a == SLAVE_ROUTINE or SLAVE_STACK - 0x400 <= a < SLAVE_STACK or \
                    drive.STACK - 0x800 <= a < drive.STACK or 0 <= a - 0x00200000 - drive.GROUND < ground:
                continue
            u, v = x.rd(a, 4), y.rd(a, 4)
            if not drive.same((a, 4, u), (a, 4, v), where):
                return f'{a:08X}: {u:08X} became {v:08X}'
    return None


def order(job):
    """(before's program, other's, its labels, the pairs of addresses, course, seed) -> (name, ticks, cars stepped, what
    differs first or None)"""
    old, new, labels, pairs, course, seed = job
    ram, where, rng = load(course), pairs.get, random.Random(f'{course} {seed}')
    sides = [side(old, ram, lambda a: a), side(new, ram, where)]
    a, b = (s.cpu for s in sides)
    name = drive.cut_ground(ram, b.low)
    ground = os.path.getsize(os.path.join(drive.ground_split.CUT, name))
    pads = a.rd(drive.CAR + drive.PADS, 4)
    held, pushed = a.rd(pads + 4, 4), a.rd(pads, 4)
    before_pad = cars = 0

    def slave_draws(on):
        at = SLAVE_ROUTINE & 0xFFFFF
        b.high[at:at + 4] = (labels['draw_sector_list_slave'] if on else 0).to_bytes(4, 'big')

    for c in (a, b):
        c.wr(c.rd(TASK_LIST, 4) + 0x12, 1, 4)           # the task steps the cars
    b.stand_in(WAIT_SLAVE, lambda: slave_draws(False))
    try:
        for tick, word in enumerate(drive.buttons(rng, TICKS)):
            for s in sides:
                s.cpu.wr(held, 2, word)
                s.cpu.wr(pushed, 2, word & ~before_pad)
                s.call(drive.CAR_TICK, 0)
                s.cpu.log = None
            before_pad = word
            for c in (a, b):
                late = []
                c.stand_in(RUN_ON_SLAVE, (lambda: c.on_slave(c.r[4])) if rng.random() < 0.5 else
                           (lambda: late.append(c.r[4])))
                if c is a:
                    c.master(AI_CARS_STEP)
                else:
                    done = tick % 5 == 4            # the slave has drawn already: the task does it all
                    left = [rng.choice((0, 1, 2, 3, 5, 99))]        # cars until it has

                    def purge():
                        left[0] -= 1
                        if left[0] <= 0:
                            slave_draws(False)
                    slave_draws(not done)
                    c.on_purge = purge
                    c.master(labels['ai_early_frame_end'])
                    c.on_purge = None
                    if bool(c.rd(labels['.L_ai_early_begun'], 4)) == done:
                        return f'{course} {seed}', tick, cars, 'stepped early with nothing to wait for' if done else \
                            'nothing was stepped early'
                    c.master(labels['ai_early_task_step'])
                for at in late:
                    c.on_slave(at)
            cars += a.rd(COUNT, 1)
            why = differs(a, b, where, ground)
            if why:
                return f'{course} {seed}', tick, cars, f'tick {tick}, {why}'
    except Stuck as e:
        return f'{course} {seed}', tick, cars, f'tick {tick}, {e}'
    return f'{course} {seed}', TICKS, cars, None


def alone(job):
    """(program, its labels, the pairs, course) -> (course, steps looked at, a car's step that touches another's or None)"""
    new, labels, pairs, course = job
    ram = load(course)
    c = side(new, ram, pairs.get).cpu
    drive.cut_ground(ram, c.low)
    cars, x = [], c.rd(FIRST, 4)
    for _ in range(c.rd(COUNT, 1)):
        cars.append(x)
        x = c.rd(x + NEXT, 4)
    high, steps = bytes(c.high), 0
    for x in cars:
        for level in range(6):
            c.high[:] = high
            c.r[:] = [0] * 16
            c.gbr = c.r[14] = x
            c.r[5], c.r[6], c.r[7] = c.rd(x, 4), c.rd(x + 8, 4), 2 * level
            c.touched = (set(), set())
            try:
                c.master(labels[CAR_ROUTINE], x)
            except Stuck as e:
                return course, steps, f'the car at {x:08X}, level {level}: {e}'
            (reads, writes), c.touched = c.touched, None
            steps += 1
            for y in cars:
                hit = [p for p in reads | writes if y <= p < y + RECORD]
                if y != x and hit:
                    return course, steps, f'the step of the car at {x:08X} touches {min(hit):08X}, of the one at {y:08X}'
    return course, steps, None


def refusals(new, labels, pairs, addresses=None):
    """What is wrong where the cars mustn't be stepped early, each condition by itself; and that they are without.
    addresses: the program to take the flags' addresses from, if not new."""
    course = rams()[0]
    ram = load(course)
    c = side(new, ram, pairs.get).cpu
    program = (addresses or new)[labels['ai_early_may'] - race.BASE:]

    def at(name):
        k = labels['.L_ai_early_' + name] - labels['ai_early_may']
        return int.from_bytes(program[k:k + 4], 'big')
    task = c.rd(TASK_LIST, 4)
    c.wr(task + 0x12, 1, 4)
    cases = [('one player', at('mode'), 1, 1, True), ('nothing', at('mode'), 1, 0, True)]
    cases += [(n, at(n), 1, 1, False) for n in NO] + [(f'mode {m}', at('mode'), 1, m, False) for m in (2, 3, 4)]
    cases += [(f'the task in state {k}', task + 0x12, 1, k, False) for k in (0, 1, 2, 3, 5, 6)]
    cases += [('another task first', task + 12, 4, 0x06028000, False), ('no task', TASK_LIST, 4, 0, False)]
    high, low, bad = bytes(c.high), bytes(c.low), []
    c.stand_in(RUN_ON_SLAVE, lambda: None)
    for name, a, n, v, may in cases:
        for entry in ('ai_early_frame_end', 'ai_early_course_wait'):
            c.high[:], c.low[:] = high, low
            for flag in NO:
                c.wr(at(flag), 1, 0)
            c.wr(at('mode'), 1, 0)
            c.wr(a, n, v)
            c.wr(SLAVE_ROUTINE, 4, labels['draw_sector_list_slave'])
            waits, c.log = [], []

            def wait():
                waits.append(1)
                c.high[SLAVE_ROUTINE & 0xFFFFF:(SLAVE_ROUTINE & 0xFFFFF) + 4] = bytes(4)
            c.stand_in(WAIT_SLAVE, wait)
            try:
                c.master(labels[entry])
            except Stuck as e:
                bad.append(f'{name}: {entry}: {e}')
                continue
            begun = c.rd(labels['.L_ai_early_begun'], 4)
            wrote = [w for w in c.log if not drive.STACK - 0x800 <= w[0] < drive.STACK]
            c.log = None
            if entry == 'ai_early_course_wait':
                right = len(waits) == (not may) and not wrote
            else:
                right = len(waits) == 1 and bool(begun) == may and (may or not wrote)
            if not right:
                bad.append(f'{name}: {entry} ' + ('doesn\'t go on' if may else 'goes on'))
    return len(cases), bad
