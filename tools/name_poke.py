"""Test the names in src/race/names.s by cause and effect: one field of the car is changed in the
running game, and what that does (and what it leaves alone) must be what the name says.

usage: name_poke.py <poke.npz>        (tools/name_record.py's)

The predictions were written from the code before the first recording. 'plain' is the same moment
driven on with the same buttons and nothing changed; row 0 is the first tick after the change.
"""
import struct
import sys

import numpy as np

import name_test as N

CAR = 0x0605224C
FORMAT = {'l': '>i', 'w': '>h', 'b': '>b'}

# what is changed: the field, and its new value from the old one
CHANGES = {
    'FRONT_MASS': lambda v: v * 3 // 2,
    'REAR_MASS': lambda v: v * 3 // 2,
    'FRONT_GAIN': lambda v: v * 5 // 4,
    'REAR_GAIN': lambda v: v * 5 // 4,
    'MOVE_SCALE': lambda v: v * 3 // 2,
    'TOW_TIMER': lambda v: 20,
    'SPIN_OUT': lambda v: 30,
    'FLIP': lambda v: 30,
    'IMPACT_TICKS': lambda v: 12,
    'WHEELSPIN_TIMER': lambda v: 20,
    'GRIP_TIMER_1': lambda v: 10,
    'GRIP_TIMER_2': lambda v: 10,
    'GRIP_TIMER_3': lambda v: 10,
    'GRIP_TIMER_4': lambda v: 10,
    'ACCEL_KIND': lambda v: 1 if v == 0 else 0,
    'GRASS_KIND': lambda v: 1 if v == 0 else 0,
    'WALL_KIND': lambda v: 1 if v == 0 else 0,
    'REAR_SIDE_FORCE': lambda v: v + 0x100000,
    'FLIPS': lambda v: v + 3,
    'PLACE': lambda v: 7,
    'HANDLING_SLOW': lambda v: 0,
    'HANDLING_QUICK': lambda v: 2,
    'UNKNOWN_1BE': lambda v: v ^ 1,         # nothing predicted
}
TESTS = []


def changed(row, change):
    """[(address, bytes)] that make the change to the first car in a row's 'vars'."""
    if change == 'UNKNOWN_1BE':
        at, f = 0x1BE, '>b'
    else:
        name = 'CAR_HANDLING' if change.startswith('HANDLING') else 'CAR_' + change
        at, f = N.SETS[name], FORMAT[N.SIZE[name]]
    old, = struct.unpack_from(f, row, CAR - N.AT + at)
    return [(CAR + at, struct.pack(f, CHANGES[change](old)))]


def test(change, says):
    def add(f):
        TESTS.append((change, says, f))
        return f
    return add


def first(a):
    return int(a[0])


def apart(p, c, names, rows=slice(0, 1)):
    """Those of the fields that differ."""
    return [n for n in names if (getattr(p, n)[rows] != getattr(c, n)[rows]).any()]


def asked(car, before, end):
    """The lateral force turn_car asked for: the force goes 3/16 of the way to it each tick."""
    was, now = first(getattr(before, end + '_LATERAL')), first(getattr(car, end + '_LATERAL'))
    return was + (now - was) * 16 / 3


def mass(end, other):
    @test(end + '_MASS', f'the {end.lower()} asks for 1.5 times the lateral force, the {other.lower()} for the same, and the '
          'car turns the same in that tick')
    def _(p, c, b):
        a, w = asked(p, b, end), asked(c, b, end)
        if abs(a) < 0x8000:
            return None, 'no lateral force asked'
        same = apart(p, c, [other + '_LATERAL', 'HEADING', 'TRAVEL', 'SPEED'])
        return abs(w / a - 1.5) < .02 and not same, f'{w / a:.4f} times; also changed: {same}'


mass('FRONT', 'REAR')
mass('REAR', 'FRONT')


@test('FRONT_GAIN', 'the front slip grows, by up to 1.25 times, and nothing of the rear end changes in that tick')
def _(p, c, b):
    if abs(first(p.FRONT_SLIP)) < 40:
        return None, 'no slip'
    k = first(c.FRONT_SLIP) / first(p.FRONT_SLIP)
    rear = apart(p, c, ['REAR_SLIP', 'REAR_GRIP', 'REAR_LIMIT', 'SLIDE_RATE'])
    return 1.05 < k < 1.27 and not rear, f'{k:.3f} times; of the rear changed: {rear}'


@test('REAR_GAIN', 'the rear slip changes and the front slip doesn\'t in that tick')
def _(p, c, b):
    if abs(first(p.REAR_LATERAL)) < 0x8000:
        return None, 'no lateral force'
    return first(p.REAR_SLIP) != first(c.REAR_SLIP) and not apart(p, c, ['FRONT_SLIP']), \
        f'rear {first(p.REAR_SLIP)} to {first(c.REAR_SLIP)}, front {first(p.FRONT_SLIP)} to {first(c.FRONT_SLIP)}'


@test('MOVE_SCALE', 'the car covers 1.5 times the distance at the same CAR_SPEED')
def _(p, c, b):
    k = np.hypot(first(c.MOVE_X), first(c.MOVE_Z)) / np.hypot(first(p.MOVE_X), first(p.MOVE_Z))
    return abs(k - 1.5) < .01 and not apart(p, c, ['SPEED']), f'{k:.4f} times'


@test('TOW_TIMER', 'the drag is 0.90 of what it was, for 20 ticks, and the car gets faster')
def _(p, c, b):
    k = c.DRAG / p.DRAG
    on = c.TOW_TIMER[:18] > 0
    return .89 < k[0] < .91 and on.all() and c.SPEED[18] > p.SPEED[18], f'{k[0]:.4f} times; speed {p.SPEED[18]} to {c.SPEED[18]}'


def runs_down(name, start, gone):
    @test(name, f'goes down by one a tick from {start}; {gone[1]}')
    def _(p, c, b):
        v = getattr(c, name)
        ok = list(v[:start - 2]) in ([start - i for i in range(start - 2)], [start - 1 - i for i in range(start - 2)])
        good, how = gone[0](p, c)
        return bool(ok and good), f'{list(map(int, v[:4]))}...; {how}'


runs_down('SPIN_OUT', 30, (lambda p, c: (c.SPEED[20] < p.SPEED[20], f'speed {p.SPEED[20]} to {c.SPEED[20]}'), 'the car loses speed'))
runs_down('FLIP', 30, (lambda p, c: (abs(c.WHEEL_ANGLE[25]) <= abs(p.WHEEL_ANGLE[25]), f'wheels {p.WHEEL_ANGLE[25]} to {c.WHEEL_ANGLE[25]}'),
                       'the front wheels don\'t steer'))
runs_down('IMPACT_TICKS', 12, (lambda p, c: (c.SPEED[8] < p.SPEED[8], f'speed {p.SPEED[8]} to {c.SPEED[8]}'), 'the car loses speed'))
runs_down('GRIP_TIMER_1', 10, (lambda p, c: ((c.DRIVE_FORCE[:8] <= p.DRIVE_FORCE[:8]).all() and first(c.DRIVE_FORCE) >= 0,
                                             f'drive {first(p.DRIVE_FORCE)} to {first(c.DRIVE_FORCE)}'), 'the drive is no higher'))
runs_down('GRIP_TIMER_2', 10, (lambda p, c: ((c.SNAP_TICKS[:8] == 0).all(), f'snap {c.SNAP_TICKS[:8].max()}'), 'no snap runs'))
runs_down('GRIP_TIMER_3', 10, (lambda p, c: (abs(first(c.REAR_LIMIT) / first(p.REAR_LIMIT) - 1.067) < .01,
                                             f'{first(c.REAR_LIMIT) / first(p.REAR_LIMIT):.4f} times'), 'the rear limit is 1.067 times'))
runs_down('GRIP_TIMER_4', 10, (lambda p, c: ((c.REAR_LIMIT[:8] >= p.REAR_LIMIT[:8]).all() and len(set(c.REAR_LIMIT[:8])) == 1,
                                             f'{first(p.REAR_LIMIT)} to {first(c.REAR_LIMIT)}'), 'the rear limit stands at its most'))


@test('WHEELSPIN_TIMER', 'the engine revs on without the car: extra rpm, less rear grip')
def _(p, c, b):
    return (c.WHEELSPIN_RPM[:8] > 0).any() and (c.REAR_GRIP[:8] < p.REAR_GRIP[:8]).any(), \
        f'extra rpm {c.WHEELSPIN_RPM[:8].max()}, rear grip {p.REAR_GRIP[:8].min()} to {c.REAR_GRIP[:8].min()}'


@test('ACCEL_KIND', 'only CAR_ACCEL and what comes of it changes: the forces are the same in that tick')
def _(p, c, b):
    same = apart(p, c, ['DRIVE_FORCE', 'DRAG', 'FRONT_LIMIT', 'REAR_LIMIT', 'FRONT_SLIP', 'REAR_SLIP'])
    return first(p.ACCEL) != first(c.ACCEL) and not same, f'{first(p.ACCEL)} to {first(c.ACCEL)}; also changed: {same}'


DRIVING = ('X Z SPEED KMH TRAVEL HEADING FRONT_SLIP REAR_SLIP FRONT_LATERAL REAR_LATERAL DRIVE_FORCE DRAG ACCEL RPM '
           'ENGINE_RPM WHEEL_ANGLE').split()


def leaves_alone(name, says):
    @test(name, says)
    def _(p, c, b):
        d = apart(p, c, DRIVING, slice(None))
        if name in ('GRASS_KIND', 'WALL_KIND'):
            off = any((getattr(p, f'SURFACE_{i}') & 4).any() for i in (1, 2, 3, 4)) if name == 'GRASS_KIND' \
                else (p.SCRAPE_TICKS != 0).any() or (p.IMPACT_TICKS != 0).any()
            if off:
                return None, 'grass or a wall in those ticks'
        return not d, f'changed: {d}'


leaves_alone('GRASS_KIND', 'on the road it changes nothing of the driving for 40 ticks')
leaves_alone('WALL_KIND', 'away from walls it changes nothing of the driving for 40 ticks')
leaves_alone('REAR_SIDE_FORCE', 'nothing reads it, so nothing of the driving changes for 40 ticks')
leaves_alone('FLIPS', 'without an impact it changes nothing of the driving for 40 ticks')
leaves_alone('PLACE', 'it changes nothing of the driving for 40 ticks')


def handling(kind, slower):
    @test('HANDLING_' + kind, f'the steering {"lags behind" if slower else "runs ahead of"} NORMAL\'s and ends no further')
    def _(p, c, b):
        a, d = np.abs(p.STEER[:12]), np.abs(c.STEER[:12])
        if (a == a[0]).all():
            return None, 'not steering'
        good = (d <= a).all() if slower else (d >= a).all()
        return bool(good and (a != d).any()), f'{a[:6].tolist()} to {d[:6].tolist()}'


handling('SLOW', True)
handling('QUICK', False)


def main():
    data = np.load(sys.argv[1])
    moments = [k.split('/')[0] for k in data.files if k.endswith('/before')]
    failed = 0
    for change, says, f in TESTS:
        lines, results = [], []
        for m in moments:
            r = [N.Car(data[f'{m}/{x}'], CAR) for x in ('plain', change, 'before')]
            ok, how = f(*r)
            results.append(ok)
            lines.append(f'           {m}: {"-" if ok is None else "yes" if ok else "NO"}  {how}')
        seen = [bool(r) for r in results if r is not None]
        verdict = 'unseen' if not seen else 'holds' if all(seen) else 'FAILS'
        failed += verdict == 'FAILS'
        print(f'{verdict:6} {change}: {says}', *lines, sep='\n')
    for m in moments:
        p, c = data[f'{m}/plain'], data[f'{m}/UNKNOWN_1BE']
        at = CAR - N.AT
        print(f'+1BE changed at {m}: car bytes that differ in 40 ticks:',
              [hex(i) for i in np.flatnonzero((p != c).any(0)[at:at + 0x1D8])][:20])
    print(f'{len(TESTS)} predictions, {failed} fail')


if __name__ == '__main__':
    main()
