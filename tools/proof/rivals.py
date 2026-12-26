"""Steps the computer's cars in CCE's order and in ours (src/race/ai/ai_early.s), and compares all of work RAM.

Each run starts from a race with computer's cars on the emulated Saturn, like drive.py's. A tick is the player's
car on random buttons in both programs, then the computer's cars. The before steps them as CCE does. The other goes
through ai_early_frame_end, as if the slave were still drawing for some of the master's cars (every fifth tick
it is done already), then ai_early_task_step for the rest. The slave's cars run before or after the master's, at
random: one CPU after the other, never at the same moment. Its drawing isn't run at all.

ai_early.s starts with random numbers in the registers and has to give back the ones its callers go on with.

What makes the order free is that no car's step touches another computer's car: that is looked at by itself. And
where ai_early_may has to say no, nothing may be stepped early.

A branch that changes what the computer's cars do on purpose (changed.py) can't be held to the before here. Then both sides
are the program as it is: one steps its cars in CCE's order, the other early.
"""
import gzip
import os
import random

import numpy as np

from proof import drive, race
from proof.sh2run import CPU, Stuck

# A course's race: its number in COURSE, its ground, its computer's cars
COURSES = {'t7': (0, 'CS0_COL.BIN', 39), 'dino': (1, 'CS1_COL.BIN', 19), 'sea': (2, 'CS2_COL.BIN', 29),
           'np': (3, 'CS3_COL.BIN', 19), 'desert': (4, 'CS4_COL.BIN', 19)}
RAM = race.shared('ram_rivals')
SEEDS, TICKS = 2, 70
# The before's
AI_CARS_STEP, CAR_ROUTINE = 0x0603E14C, 'attract_ai_gate'
# The main program's, where the before has it, and the race program's variables, where the before has them
RUN_ON_SLAVE, WAIT_SLAVE, SLAVE_ROUTINE, TASK_LIST = 0x06007500, 0x0600751C, 0x06005100, 0x060FFC00
FIRST, COUNT, ORDER, ORDER_END = 0x060529A8, 0x060529AC, 0x060529AE, 0x060529E0
COURSE = 0x06054920
# Kept in the first car's record for all of them, by label and how far past it: they may read it, and not write it
READ_BY_ALL = (('ARCADE_AI', 14),)              # 1 in a race with the arcade's cars; not in every build
NEXT, LEVEL, RECORD = 0x84, 0x98, 0x100         # in a computer's car
CCR, WHICH_CPU = 0xFFFFFE92, 0xFFFFFFE2
SLAVE_STACK = 0x06001000
# ai_early_may's flags, where the before has them: not from the program that is tested, as it may ask about another
MODE = 0x002FC233
NO = {'paused': 0x06051608, 'debug_camera': 0x06051614, 'restart': 0x06051609, 'autopilot': 0x06054924,
      'attract': 0x0601335C, 'result': 0x06051615}
# What the callers go on with: after the wait at the end of draw_course all that main_wait_slave leaves alone
KEEPS = {'ai_early_frame_end': range(8, 16), 'ai_early_course_wait': range(3, 16)}


def make(cue, folder):
    """Races on each course from boot, by tools/cpu_med.py, for keep(). The disc's race program has to be the before's."""
    import cpu_med
    m = cpu_med.Mednafen(cue, 'rivals', 1800)
    try:
        for course in COURSES:
            state = cpu_med.race_state(m, course, folder)
            if isnt(course, drive.from_state(state)):       # that disc takes longer to load than ours now
                m.frames(450)
                m.save(state)
    finally:
        m.quit()


def keep(folder):
    """Keeps the memory of a race on each course, out of the save states <course>.mcs in folder."""
    races = {c: drive.from_state(os.path.join(folder, c + '.mcs')) for c in COURSES}
    for course, ram in races.items():
        if why := isnt(course, ram):
            raise ValueError(f'{os.path.join(folder, course)}.mcs: {why}')
    os.makedirs(RAM, exist_ok=True)
    for course, ram in races.items():
        race.put(os.path.join(RAM, course + '.gz'), gzip.compress(ram, 6, mtime=0))


def isnt(course, ram):
    """Why a memory isn't a race on the course with all its computer's cars, or None."""
    number, ground, count = COURSES[course]
    before, _ = race.before()
    if (np.frombuffer(ram, 'u1', len(before), race.BASE & 0xFFFFF) == np.frombuffer(before, 'u1')).mean() < 0.99:
        return 'its race program isn\'t laid out as the before\'s, so its pointers lead elsewhere'
    if ram[COURSE & 0xFFFFF] != number:
        return f'a race on course {ram[COURSE & 0xFFFFF]}, not {number}'
    try:
        name = drive.cut_ground(ram, bytearray(0x100000))
    except Stuck as e:
        return str(e)
    if name != ground:
        return f'the ground is {name}, not {ground}'
    cars, x = [], int.from_bytes(ram[FIRST & 0xFFFFF:][:4], 'big')
    while x and x not in cars and 0x06000000 <= x < 0x06100000 - RECORD:
        cars.append(x)
        x = int.from_bytes(ram[(x & 0xFFFFF) + NEXT:][:4], 'big')
    if x or len(cars) != count or ram[COUNT & 0xFFFFF] != count:
        return f'{len(cars)} computer\'s cars in a row and {ram[COUNT & 0xFFFFF]} counted, not {count}'
    return None


def wrong():
    """What is wrong with the races that are kept."""
    out = []
    for course in COURSES:
        try:
            if why := isnt(course, load(course)):
                out.append(f'{course}: {why}')
        except FileNotFoundError:
            out.append(f'{course} isn\'t there')
        except ValueError as e:
            out.append(str(e))
    return out


def load(course):
    return race.unzip(os.path.join(RAM, course + '.gz'))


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

    def early(self, at, rng, keeps=()):
        """Runs a routine of ai_early.s with anything in the registers: which of keeps, and gbr, it didn't give back."""
        self.r[:] = [rng.getrandbits(32) for _ in range(15)] + [drive.STACK]
        self.gbr, self.mach, self.macl = (rng.getrandbits(32) for _ in range(3))
        was, gbr = self.r[:], self.gbr
        super().call(at, self.r[4])
        lost = [f'r{i}' for i in keeps if self.r[i] != was[i]] + ['gbr'] * (bool(keeps) and self.gbr != gbr)
        return ' and '.join(lost)


def side(program, ram, where):
    s = drive.Side(program, ram, where)
    for a in range(ORDER, ORDER_END):       # bytes, no pointers
        s.cpu.high[s.at(a) & 0xFFFFF] = ram[a & 0xFFFFF]
    s.cpu = Pair(s.cpu.high, s.cpu.low)
    s.cpu.io[WHICH_CPU] = 0
    return s


def variables(x, y):
    """Where two sides have each long of the before's variables: two lists of places in high work RAM, and all of them."""
    both = [(x.where(a), y.where(a)) for a in range(race.END, race.VARIABLES_END, 4)]
    both = [(p & 0xFFFFF, q & 0xFFFFF) for p, q in both if p is not None and q is not None]
    if any((p | q) & 3 for p, q in both):
        raise SystemExit('the variables aren\'t a multiple of 4 from where they were')
    return [np.array(k) // 4 for k in zip(*both)] + [{0x06000000 + p for k in both for p in k}]


def differs(xs, ys, ground, at):
    """The first place in work RAM where two sides aren't the same, or None. at: variables()."""
    x, y = xs.cpu, ys.cpu
    where = (lambda a: a) if xs.where is ys.where else ys.where
    m, n = (np.frombuffer(c.high, '>u4') for c in (x, y))
    for i in np.nonzero(m[at[0]] != n[at[1]])[0]:
        a, b = (0x06000000 + 4 * int(k[i]) for k in at[:2])
        u, v = x.rd(a, 4), y.rd(b, 4)
        if not drive.same((a, 4, u), (a, 4, v), lambda k: a if k == a else where(k)):
            return f'{a:08X}: {u:08X} became {v:08X}' + (f' at {b:08X}' if a != b else '')
    for base, m, n in ((0x06000000, x.high, y.high), (0x00200000, x.low, y.low)):
        for i in np.nonzero(np.frombuffer(m, '>u4') != np.frombuffer(n, '>u4'))[0]:
            a = base + 4 * int(i)
            if race.BASE <= a < drive.RACE_END or a in at[2] or a == SLAVE_ROUTINE or SLAVE_STACK - 0x400 <= a < SLAVE_STACK or \
                    drive.STACK - 0x800 <= a < drive.STACK or 0 <= a - 0x00200000 - drive.GROUND < ground:
                continue
            u, v = x.rd(a, 4), y.rd(a, 4)
            if not drive.same((a, 4, u), (a, 4, v), where):
                return f'{a:08X}: {u:08X} became {v:08X}'
    return None


def order(job):
    """(before's program, other's, its labels, the pairs of addresses, course, seed) -> (name, ticks, cars stepped, what
    differs first or None). Without a before the other is held to itself."""
    old, new, labels, pairs, course, seed = job
    ram, where, rng = load(course), pairs.get, random.Random(f'{course} {seed}')
    sides = [side(old, ram, lambda a: a) if old else side(new, ram, where), side(new, ram, where)]
    a, b = (s.cpu for s in sides)
    name = drive.cut_ground(ram, b.low)
    if not old:
        drive.cut_ground(ram, a.low)
    at = variables(*sides)
    ground = os.path.getsize(os.path.join(drive.ground_split.CUT, name))
    buttons_at = []                         # each side's two words: the buttons held, and the ones just pressed
    for s in sides:
        pads = s.rd(drive.CAR + drive.PADS, 4)
        buttons_at.append((s.cpu.rd(pads + 4, 4), s.cpu.rd(pads, 4)))
    before_pad = cars = 0

    def slave_draws(on):
        k = SLAVE_ROUTINE & 0xFFFFF
        b.high[k:k + 4] = (labels['draw_sector_list_slave'] if on else 0).to_bytes(4, 'big')

    for c in (a, b):
        c.wr(c.rd(TASK_LIST, 4) + 0x12, 1, 4)           # the task steps the cars
    b.stand_in(WAIT_SLAVE, lambda: slave_draws(False))
    try:
        for tick, word in enumerate(drive.buttons(rng, TICKS)):
            for s, (held, pushed) in zip(sides, buttons_at):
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
                    c.master(sides[0].at(AI_CARS_STEP))
                else:
                    done = tick % 5 == 4            # the slave has drawn already: the task does it all
                    left = [rng.choice((0, 1, 2, 3, 5, 99))]        # cars until it has

                    def purge():
                        left[0] -= 1
                        if left[0] <= 0:
                            slave_draws(False)
                    slave_draws(not done)
                    c.on_purge = purge
                    lost = c.early(labels['ai_early_frame_end'], rng, KEEPS['ai_early_frame_end'])
                    c.on_purge = None
                    if lost:
                        return f'{course} {seed}', tick, cars, f'ai_early_frame_end changes {lost}'
                    if bool(c.rd(labels['.L_ai_early_begun'], 4)) == done:
                        return f'{course} {seed}', tick, cars, 'stepped early with nothing to wait for' if done else \
                            'nothing was stepped early'
                    c.early(labels['ai_early_task_step'], rng)
                for routine in late:
                    c.on_slave(routine)
            cars += sides[0].rd(COUNT, 1)
            why = differs(*sides, ground, at)
            if why:
                return f'{course} {seed}', tick, cars, f'tick {tick}, {why}'
    except Stuck as e:
        return f'{course} {seed}', tick, cars, f'tick {tick}, {e}'
    return f'{course} {seed}', TICKS, cars, None


def alone(job):
    """(program, its labels, the pairs, course) -> (course, steps looked at, a car's step that touches another's or None)"""
    new, labels, pairs, course = job
    ram = load(course)
    s = side(new, ram, pairs.get)
    c = s.cpu
    drive.cut_ground(ram, c.low)
    cars, x = [], s.rd(FIRST, 4)
    for _ in range(s.rd(COUNT, 1)):
        cars.append(x)
        x = c.rd(x + NEXT, 4)
    high, steps = bytes(c.high), 0
    by_all = {labels[n] + far for n, far in READ_BY_ALL if n in labels}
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
                hit = [p for p in reads - by_all | writes if y <= p < y + RECORD]
                if y != x and hit:
                    return course, steps, f'the step of the car at {x:08X} touches {min(hit):08X}, of the one at {y:08X}'
    return course, steps, None


def steps(new, pairs, course):
    """The places run when the computer's cars are stepped once, in CCE's order."""
    ram = load(course)
    s = side(new, ram, pairs.get)
    drive.cut_ground(ram, s.cpu.low)
    s.cpu.wr(s.cpu.rd(TASK_LIST, 4) + 0x12, 1, 4)
    s.cpu.stand_in(RUN_ON_SLAVE, lambda: s.cpu.on_slave(s.cpu.r[4]))
    s.cpu.stand_in(WAIT_SLAVE, lambda: None)
    s.cpu.master(s.at(AI_CARS_STEP))
    return s.cpu.ran


def refusals(new, labels, pairs):
    """(cases, what is wrong) where the cars mustn't be stepped early, each condition by itself; and that they are
    without."""
    ram, rng = load('t7'), random.Random(1)
    s = side(new, ram, pairs.get)
    c = s.cpu
    task = c.rd(TASK_LIST, 4)
    c.wr(task + 0x12, 1, 4)
    cases = [('one player', MODE, 1, 1, True), ('nothing', MODE, 1, 0, True)]
    cases += [(n, a, 1, 1, False) for n, a in NO.items()] + [(f'mode {m}', MODE, 1, m, False) for m in (2, 3, 4)]
    cases += [(f'the task in state {k}', task + 0x12, 1, k, False) for k in (0, 1, 2, 3, 5, 6)]
    cases += [('another task first', task + 12, 4, 0x06028000, False), ('no task', TASK_LIST, 4, 0, False)]
    high, low, bad = bytes(c.high), bytes(c.low), []
    c.stand_in(RUN_ON_SLAVE, lambda: None)
    for name, a, n, v, may in cases:
        for entry in ('ai_early_frame_end', 'ai_early_course_wait'):
            c.high[:], c.low[:] = high, low
            for flag in (*NO.values(), MODE):
                s.wr(flag, 1, 0)
            s.wr(a, n, v)
            c.wr(SLAVE_ROUTINE, 4, labels['draw_sector_list_slave'])
            waits, c.log = [], []

            def wait():
                waits.append(1)
                c.high[SLAVE_ROUTINE & 0xFFFFF:(SLAVE_ROUTINE & 0xFFFFF) + 4] = bytes(4)
            c.stand_in(WAIT_SLAVE, wait)
            try:
                lost = c.early(labels[entry], rng, KEEPS[entry])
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
            if lost:
                bad.append(f'{name}: {entry} changes {lost}')
    return len(cases), bad
