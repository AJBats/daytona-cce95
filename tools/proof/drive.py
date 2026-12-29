"""Drives the car with two builds of the race program and compares everything they write (sh2run.py).

Each run starts from a race on the emulated Saturn: work RAM out of a save state of the driving bot's, with
the build's own program put in. The player's car is set up anew by the game's own code for one of its cars,
controllers and gearboxes; then the game's car tick (06037E28) runs tick after tick on buttons drawn at
random. Every write to memory of every tick has to be the same one, in the same order, but for the stack and
for addresses in the program and its variables, which have to be the same place: a build may have those anywhere.
"""
import gzip
import os
import random
import struct

import numpy as np

import ground_split
from proof import main_before, race
from proof.sh2run import CPU, Stuck

CAR, CONFIG = 0x0605224C, 0x060540B4
CAR_TICK, CAR_SETUP = 0x06037E28, 0x060352E8     # the before's: the player's car a tick; its own part, by mode
GROUND = 0x20000                                 # the course's ground, in low work RAM
STACK = 0x06003F00                               # out of the way of the game's
ANALOG = 0x060540F8                              # what the analog controllers' pointers are made to point at
MODE, PADS, TYPE, KIND, GEARBOX = 0x5C, 0x15C, 0x16A, 0x168, 0x174
SPIN, FLIP = 0xB0, 0xB4
KEYS_GAS, KEYS_BRAKE, ON_GAS_TRIGGER, ON_BRAKE_TRIGGER = 0x18, 0x1A, 0x80, 0x08
COACH_SPEAKS = 0x25A0078C                        # SOUND_CONTROL_6: the coach says nothing while it is set
EXTRA_BEFORE, EXTRA = 0x002FE7C0, 0x002FD740     # the save's extra part, where the before has it and where we do
GAS, BRAKE, RIGHT, LEFT, UP, DOWN = 0x0100, 0x0200, 0x8000, 0x4000, 0x0080, 0x0008
RACE_END = 0x06057800                            # race.ld: the race program and its variables end before it
RAM = race.shared('ram')
# A course: the folder of the bot's race on it, its ground; and which of that race's states are taken
COURSES = {'desert': ('opt2_desert', 'CS4_COL.BIN'), 'dino': ('opt2_dino', 'CS1_COL.BIN'),
           'np': ('opt2_np', 'CS3_COL.BIN'), 'sea': ('opt2_sea', 'CS2_COL.BIN')}
MOMENTS = (10, 30)


def from_state(path):
    d = race.unzip(path)
    out = []
    for name in (b'\x08WorkRAMH', b'\x08WorkRAML'):
        at = d.find(name + struct.pack('<I', 0x100000)) + len(name) + 4
        if at < len(name) + 4 or len(d) < at + 0x100000:
            raise ValueError(f'{path} is damaged, or no save state of the Saturn\'s: it has no work RAM')
        out.append(np.frombuffer(d[at:at + 0x100000], '<u2').astype('>u2').tobytes())
    return b''.join(out)


def keep(states):
    """Keeps the memory of two moments of the bot's race on each course, out of its save states."""
    moments = {f'{course}_{n}': from_state(os.path.join(states, folder, 'states', f's{n:03d}.mcs'))
               for course, (folder, _) in COURSES.items() for n in MOMENTS}
    if bad := faults(moments):
        raise ValueError('; '.join(bad))
    os.makedirs(RAM, exist_ok=True)
    for name, ram in moments.items():
        race.put(os.path.join(RAM, name + '.gz'), gzip.compress(ram, 6, mtime=0))


def rams():
    return sorted(f'{course}_{n}' for course in COURSES for n in MOMENTS)


def faults(moments):
    """What is wrong with {name: memory}, the moments the drives start from: all there, each on its course, no two alike."""
    out, seen = [f'{n} isn\'t there' for n in rams() if n not in moments], {}
    for name, ram in sorted(moments.items()):
        try:
            ground = cut_ground(ram, bytearray(0x100000))
        except Stuck as e:
            ground = str(e)
        if ground != COURSES[name.split('_')[0]][1]:
            out.append(f'{name} isn\'t on its course: {ground}')
        if ram in seen:
            out.append(f'{name} is the same as {seen[ram]}')
        seen[ram] = name
    return out


def wrong():
    """What is wrong with the moments that are kept."""
    moments = {}
    for name in rams():
        path = os.path.join(RAM, name + '.gz')
        try:
            if os.path.exists(path):
                moments[name] = race.unzip(path)
        except ValueError as e:
            return [str(e)]
    return faults(moments)


def ours(a):
    """Whether an address is in the before's program or its variables, which another build may have elsewhere: behind its
    program, or some of them anywhere else that is free."""
    return race.BASE <= a < race.VARIABLES_END


class Side:
    """One build in its own copy of the memory. where: an address in the before's program or variables -> this one's.
    kept: the (place, bytes) of what its rewritten files keep for themselves, writes to which aren't compared."""

    def __init__(self, program, ram, where, kept=()):
        self.kept = kept
        high, low = bytearray(ram[:0x100000]), bytearray(ram[0x100000:])
        self.where = where
        for mem in (high, low):             # pointers into the program, wherever the race keeps them
            for i, v in enumerate(struct.unpack('>262144I', mem)):
                if ours(v & ~0x20000000):
                    q = where(v & ~0x20000000)
                    if q is not None:
                        struct.pack_into('>I', mem, 4 * i, q | v & 0x20000000)
        self.lay_out(program, high)
        self.cpu = CPU(high, low)

    def lay_out(self, program, high):
        """Puts the build's program in, and the variables where it has them; what else it has there starts at 0."""
        first, end = race.END & 0xFFFFF, race.VARIABLES_END & 0xFFFFF
        values, places = high[first:end], [self.where(a) for a in range(race.END, race.VARIABLES_END)]
        behind = race.BASE + len(program)
        if any(a is not None and not behind <= a < 0x06100000 for a in places):
            raise ValueError(f'a variable is at {min(a for a in places if a is not None):08X}, not behind the program')
        high[behind & 0xFFFFF:end] = bytes(max(end - (behind & 0xFFFFF), 0))
        high[race.BASE & 0xFFFFF:behind & 0xFFFFF] = program
        last = max((a for a in places if a is not None and a < RACE_END), default=0) + 1 & 0xFFFFF
        if last > end:
            high[end:last] = bytes(last - end)
        for a, v in zip(places, values):
            if a is not None:
                high[a & 0xFFFFF] = v
        for a, data in main_before.tables():
            high[a & 0xFFFFF:(a & 0xFFFFF) + len(data)] = data

    def at(self, a):
        """Where this build has a place of the before's."""
        if not ours(a):
            return a
        to = self.where(a)
        if to is None:
            raise Stuck(f'the program has no {a:08X} of the before\'s')
        return to

    def rd(self, a, n):
        return self.cpu.rd(self.at(a), n)

    def wr(self, a, n, v):
        self.cpu.wr(self.at(a), n, v)

    def call(self, at, r4):
        c = self.cpu
        c.r[15] = STACK
        c.log = []
        try:
            c.call(self.at(at), self.at(r4))
        except Stuck as e:
            c.log.append(str(e))
        return [w for w in c.log if type(w) is str or not STACK - 0x800 <= w[0] < STACK
                and not any(lo <= w[0] < lo + n for lo, n in self.kept)]


def cut_ground(ram, low):
    """Puts the course's ground as the disc has it now, its squares cut, in place of the before's."""
    for name in ground_split.FILES:
        old, new = (open(os.path.join(d, name), 'rb').read() for d in (ground_split.UNCUT, ground_split.CUT))
        if ram[0x100000 + GROUND:0x100000 + GROUND + len(old)] == old:
            low[GROUND:GROUND + len(new)] = new
            return name
    raise Stuck('the memory has none of the grounds')


def same(w, v, where):
    """Whether a write of the before's is the other's, wherever that has what the addresses mean."""
    if type(w) is str or type(v) is str:
        return w == v
    if w[1] != v[1]:
        return False
    a = where(w[0] & ~0x20000000) if ours(w[0] & ~0x20000000) else w[0]
    if a is not None and a != w[0]:
        a |= w[0] & 0x20000000
    x = where(w[2] & ~0x20000000) if ours(w[2] & ~0x20000000) else None
    return a == v[0] and (w[2] == v[2] or x is not None and x | w[2] & 0x20000000 == v[2])


def buttons(rng, ticks):
    """Pad words for some ticks: mostly on the gas, steering held or tapped, some braking and shifting."""
    word, left = 0, 0
    for _ in range(ticks):
        if left <= 0:
            word = rng.choice((GAS, GAS, GAS, GAS, BRAKE, GAS | BRAKE, 0))
            word |= rng.choice((LEFT, RIGHT, LEFT, RIGHT, 0, LEFT | RIGHT))
            left = rng.choice((1, 2, 3, 5, 8, 15, 25))
        left -= 1
        yield word | (rng.choice((UP, DOWN)) if rng.random() < 0.06 else 0)


def scenario(job):
    """(before's program, other's, the pairs of addresses, ram's name, car, controller, gearbox, seed, ticks,
    whether the other searches the cut ground, what each side's rewritten files keep for themselves)
    -> (name, ticks run, what differs first or None, writes compared, the before's places run, the bytes
    of its program it read)"""
    old, new, pairs, ram_name, car, controller, gearbox, seed, ticks, cut, kept = job
    name = f'{ram_name} car {car} controller {controller} {"MT" if gearbox else "AT"}'
    ram = race.unzip(os.path.join(RAM, ram_name + '.gz'))
    where = pairs.get
    sides = [Side(old, ram, lambda a: a, kept[0]), Side(new, ram, where, kept[1])]
    if cut:     # new searches the cut squares; a before with a bit flipped has CCE's search
        cut_ground(ram, sides[1].cpu.low)
    rng = random.Random(seed)
    writes, before_pad = 0, 0
    a = sides[0].cpu

    def compare(tick, x, y):
        if len(x) == len(y) and all(same(v, w, where) for v, w in zip(x, y)):
            return None
        i = next((i for i, (v, w) in enumerate(zip(x, y)) if not same(v, w, where)), min(len(x), len(y)))
        show = lambda k: k[i] if i < len(k) and type(k[i]) is str else \
            '{:08X} <- {:X}'.format(k[i][0], k[i][2]) if i < len(k) else 'nothing'       # noqa: E731
        return f'tick {tick}, write {i + 1}: {show(x)} became {show(y)}'

    def each(at, n, v):
        for s in sides:
            s.wr(at, n, s.at(v) if n == 4 else v)

    pads = a.rd(CAR + PADS, 4)
    held, pushed = a.rd(pads + 4, 4), a.rd(pads, 4)
    for k in (8, 12, 16):
        each(pads + k, 4, ANALOG + (k - 8) // 4)
    each(CONFIG + 1, 1, car)
    each(CONFIG + 2, 1, rng.randrange(3))
    each(CONFIG + 3, 1, gearbox)
    each(CAR + KIND, 2, car)
    each(CAR + TYPE, 2, controller)
    each(CAR + GEARBOX, 2, gearbox)
    each(CAR + 0x1C9, 1, rng.randrange(3))
    for k in range(0, 64, 4):
        each(EXTRA + k, 4, a.rd(EXTRA_BEFORE + k, 4))
    steering = rng.randrange(3)                 # the STEERING choice: the controller's own, or one of two
    for extra in (EXTRA_BEFORE, EXTRA):
        each(extra, 1, steering)
    if controller == 2 and rng.random() < 0.7:
        each(pads + KEYS_GAS, 2, ON_GAS_TRIGGER)
        each(pads + KEYS_BRAKE, 2, ON_BRAKE_TRIGGER)
    # What the coach says of a slide, a spin-out or a flip is not the driving, and differs on purpose (docs/coach.md):
    # he is taken to be speaking all the time, so that neither side starts a line
    each(COACH_SPEAKS, 1, 1)
    each(CAR + MODE, 4, 0)
    bad = compare('setup', *(s.call(CAR_SETUP, CAR) for s in sides))
    each(CAR + MODE, 4, 1)
    analog = [128, 0, 0]
    for tick, word in enumerate(buttons(rng, ticks)):
        if bad:
            return name, tick, bad, writes, sorted(a.ran), read(a)
        each(held, 2, word)
        each(pushed, 2, word & ~before_pad)
        before_pad = word
        if rng.random() < 0.3:
            analog = [rng.randrange(256), rng.choice((0, 0, 60, 140, 255)), rng.choice((0, 0, 0, 90, 255))]
        for i, v in enumerate(analog):
            each(ANALOG + i, 1, v)
        k = rng.random()
        if k < 0.004:                       # a spin-out, a flip
            each(CAR + SPIN, 4, 72)
        elif k < 0.008:
            each(CAR + FLIP, 4, rng.choice((60, 86, 116)))
        x, y = (s.call(CAR_TICK, 0) for s in sides)
        writes += len(x)
        bad = compare(tick, x, y)
    return name, ticks, bad, writes, sorted(a.ran), read(a)


def read(cpu):
    return {0x06000000 + o + i for o, n in cpu.reads for i in range(n)}
