"""Do two builds of the race program draw the same? Runs the model drawing of both on real memory of races, in the
SH-2 interpreter of the driving test (tools/proof/sh2run.py), and compares every VDP1 command, the depth buckets and
the points.

usage: draw_check.py capture CUE [--courses t7 dino ...] [--at 60 700 1500]
         races each course in Mednafen on the disc and keeps the work RAM of those ticks: build/draw_check/COURSE_TICK.gz,
         with the disc's own program noted in them (build/race/race.elf has to be the disc's)
       draw_check.py compare BEFORE.elf BEFORE.bin AFTER.elf AFTER.bin [--turns 3] [--only t7] [--cars]
         draws every sector of the course round the camera of each memory, as it stood and turned at random, with the
         course's routine and with the cars'; --cars: and the cars' models. Prints each kind of difference and how often.
"""
import argparse
import gzip
import json
import math
import os
import random
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from cpu_med import Driver, Mednafen, race_state, symbols  # noqa: E402
from proof.sh2run import CPU, Stuck  # noqa: E402

KEPT = os.path.join(ROOT, 'build', 'draw_check')
BASE, STACK, MATRIX = 0x28000, 0x06003F00, 0x06003800
COMMANDS, BUCKETS, POINTS, CONTEXT = 0x1B000, 0x60000, 0x58000, 0x57800


def capture(a):
    os.makedirs(KEPT, exist_ok=True)
    race = symbols(os.path.join(ROOT, 'build', 'race', 'race.elf'))
    json.dump({k: race[k] for k in ('race_ram', 'race_ram_end', 'race_far_ram', 'race_far_ram_end', 'race_model_ram',
                                    'race_model_ram_end', 'LOOSE_THINGS', 'TWO_CARS', 'COURSE_MODELS', 'PLAYER_CAR_MODELS', 'bucket_add') if k in race}, open(os.path.join(KEPT, 'disc.json'), 'w'))
    for course in a.courses:
        m = Mednafen(a.cue, 'draw_check_' + course)
        try:
            race_state(m, course, os.path.join(ROOT, 'build', 'scratch', 'cpu_med', 'states_draw_check'))
            driver = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', course + '.csv'))
            for _ in range(900):
                if m.word(race['RACE_STATE'], '>B') == 1:
                    break
                m.frames(4)
            for tick in range(max(a.at) + 1):
                driver.step()
                m.frames(2)
                if tick in a.at:
                    ram = m.read(0x06000000, 0x100000) + m.read(0x00200000, 0x100000)
                    with open(os.path.join(KEPT, f'{course}_{tick}.gz'), 'wb') as f:
                        f.write(gzip.compress(ram, 6, mtime=0))
                    m.shot(os.path.join(KEPT, f'{course}_{tick}.png'))
                    print(course, tick, 'kept', flush=True)
        finally:
            m.quit()


class Side:
    """A build in a copy of the memory: its program, and the race's variables where it has them."""

    def __init__(self, elf, program, ram, disc):
        self.sym = symbols(elf)
        high = bytearray(ram[:0x100000])
        # the stretches a build may have in different places
        apart = ('race_ram', 'LOOSE_THINGS', 'TWO_CARS', 'COURSE_MODELS', 'PLAYER_CAR_MODELS')
        ends = [disc['TWO_CARS' if 'race_far_ram' in disc else 'LOOSE_THINGS'],
                disc.get('race_far_ram_end', disc['TWO_CARS']),
                disc['PLAYER_CAR_MODELS' if 'race_model_ram' in disc else 'COURSE_MODELS'],
                disc.get('race_model_ram_end', disc['PLAYER_CAR_MODELS']), disc['race_ram_end']]
        variables = {k: bytes(high[disc[k] & 0xFFFFF:end & 0xFFFFF]) for k, end in zip(apart, ends)}
        code = open(program, 'rb').read()
        high[BASE:BASE + len(code)] = code
        for k, held in variables.items():
            at = self.sym[k] & 0xFFFFF
            high[at:at + len(held)] = held
        # the block outside the race program (src/vdp1x.c) calls the race's bucket_add
        links, tail = struct.pack('>I', disc['bucket_add']), struct.pack('>I', self.sym['bucket_add'])
        high[:BASE] = high[:BASE].replace(links, tail)
        self.cpu = CPU(high, ram[0x100000:])

    def run(self, name, **regs):
        c = self.cpu
        c.r[15] = STACK
        for k, v in regs.items():
            if k != 'r4':
                c.r[int(k[1:])] = v
        c.call(self.sym[name], regs.get('r4', 0))

    def fresh(self, room=None):
        """An empty list and empty buckets; room: only so many slots left in the list."""
        h = self.cpu.high
        h[COMMANDS:COMMANDS + 0x6000] = bytes(0x6000)
        h[BUCKETS:BUCKETS + 0x5000] = bytes(0x5000)
        limit = int.from_bytes(h[CONTEXT + 0x8A:CONTEXT + 0x8C], 'big')
        h[CONTEXT + 0x88:CONTEXT + 0x8A] = (limit - room if room else 0x20).to_bytes(2, 'big')
        h[POINTS:POINTS + 0x4000] = bytes(0x4000)

    def result(self):
        h = self.cpu.high
        return {'commands': bytes(h[COMMANDS:COMMANDS + 0x6000]), 'buckets': bytes(h[BUCKETS:BUCKETS + 0x5000]),
                'slots used': bytes(h[CONTEXT + 0x88:CONTEXT + 0x8A]),
                'counts': bytes(h[CONTEXT + 0xA8:CONTEXT + 0xAC]),
                'registers': struct.pack('>4I', self.cpu.r[4], self.cpu.r[14], self.cpu.r[15], self.cpu.gbr)}


def turned(matrix, yaw, pitch):
    """The 3 x 4 matrix (16.16, the view's) turned about the camera's own axes."""
    v = [x / 65536 for x in struct.unpack('>12i', matrix)]
    rows = [v[0:4], v[4:8], v[8:12]]
    c, s = math.cos(yaw), math.sin(yaw)
    a, b = rows[0], rows[2]
    rows[0], rows[2] = [c * x + s * z for x, z in zip(a, b)], [c * z - s * x for x, z in zip(a, b)]
    c, s = math.cos(pitch), math.sin(pitch)
    a, b = rows[1], rows[2]
    rows[1], rows[2] = [c * x + s * z for x, z in zip(a, b)], [c * z - s * x for x, z in zip(a, b)]
    return struct.pack('>12i', *(int(x * 65536) for r in rows for x in r))


def compare(a):
    disc = json.load(open(os.path.join(KEPT, 'disc.json')))
    rng = random.Random(7)
    kinds, drawn, models, attributes = {}, 0, 0, {}
    for name in sorted(os.listdir(KEPT)):
        if not name.endswith('.gz') or a.only and not name.startswith(tuple(a.only)):
            continue
        ram = gzip.decompress(open(os.path.join(KEPT, name), 'rb').read())
        sides = [Side(a.before[0], a.before[1], ram, disc), Side(a.after[0], a.after[1], ram, disc)]
        s = sides[0]
        high = s.cpu.high
        word = lambda at, n=4: s.cpu.rd(at, n)  # noqa: E731
        view = bytes(high[s.sym['VIEW_MATRIX_FOR_SECTORS'] & 0xFFFFF:][:48])
        table, mask = word(s.sym['COURSE_MODEL_LIST']), word(s.sym['SECTOR_MASK'], 2)
        sectors = [s.cpu.rd(table + 4 * i, 4) for i in range(mask + 1)]
        cars = [word(s.sym[k]) for k in sorted(s.sym) if k.startswith('CAR_MODEL_')]
        cars = [p for p in cars if p >> 20 in (0x002, 0x060) and 0 < word(p, 2) < 400 and 0 < word(p + 2, 2) < 400] \
            if a.cars else []
        jobs = [('draw_model_clipped', p) for p in dict.fromkeys(sectors) if p]
        jobs += [('draw_model', p) for p in dict.fromkeys(sectors[::4] + cars) if p]
        before = drawn
        for turn in range(a.turns):
            for side in sides:              # every other turn as on a mirrored course
                side.run('facing_test_mirror', r4=turn & 1)
                side.cpu.blocks.clear()     # it rewrites instructions
            matrix = view if not turn else turned(view, rng.uniform(-3.14, 3.14), rng.uniform(-0.3, 0.3))
            for routine, model in jobs:
                out = []
                m = matrix
                if model in cars:           # a car stands before the camera
                    m = struct.pack('>12i', *(int(x * 65536) for r, d in zip(
                        (struct.unpack('>12i', matrix)[k:k + 3] for k in (0, 4, 8)),
                        (rng.uniform(-3, 3), rng.uniform(-1, 2), rng.uniform(0.2, 20)))
                        for x in [v / 65536 for v in r] + [d]))
                for side in sides:
                    side.fresh(40 if turn % 5 == 4 else None)   # and now and then the list runs full
                    side.cpu.high[MATRIX & 0xFFFFF:(MATRIX & 0xFFFFF) + 48] = m
                    try:
                        side.run(routine, r4=MATRIX, r5=model, **{f'r{k}': 0x1111 * k for k in range(6, 15)})
                        out.append(side.result())
                    except Stuck as e:
                        out.append({'stuck': str(e)})
                models += 1
                if 'commands' in out[0]:
                    drawn += (int.from_bytes(out[0]['slots used'], 'big') - 0x20) // 4 if turn % 5 != 4 else 0
                for k in out[0].keys() | out[1].keys():
                    x, y = out[0].get(k), out[1].get(k)
                    if x != y:
                        kinds.setdefault((routine, k), []).append((name, turn, f'{model:08X}', x, y))
        print(f'{name}: {len(jobs)} models x {a.turns}, {drawn - before} commands', flush=True)
    for (routine, k), rows in sorted(kinds.items()):
        print(f'{routine}, {k}: {len(rows)} models differ')
        for name, turn, model, x, y in rows[:a.show]:
            if isinstance(x, bytes) and isinstance(y, bytes):
                at = [i for i in range(0, len(x), 4) if x[i:i + 4] != y[i:i + 4]]
                print(f'  {name} turn {turn} model {model}: {len(at)} longs, ' +
                      ', '.join(f'+{i:X} {x[i:i + 4].hex()} {y[i:i + 4].hex()}' for i in at[:6]))
            else:
                print(f'  {name} turn {turn} model {model}: {str(x)[:80]} | {str(y)[:80]}')
    print(f'{models} models, {drawn} commands: ' + ('all the same' if not kinds else 'DIFFERENT'))
    return bool(kinds)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='what', required=True)
    c = sub.add_parser('capture')
    c.add_argument('cue')
    c.add_argument('--courses', nargs='+', default=['t7', 'dino', 'sea', 'np', 'desert'])
    c.add_argument('--at', type=int, nargs='+', default=[60, 700, 1500])
    d = sub.add_parser('compare')
    d.add_argument('before', nargs=2)
    d.add_argument('after', nargs=2)
    d.add_argument('--turns', type=int, default=3)
    d.add_argument('--cars', action='store_true', help='the cars\' models too')
    d.add_argument('--show', type=int, default=4)
    d.add_argument('--only', nargs='+')
    a = ap.parse_args()
    if a.what == 'capture':
        capture(a)
    else:
        a.before, a.after = tuple(a.before), tuple(a.after)
        sys.exit(compare(a))


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('capture',))
