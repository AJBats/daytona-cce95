"""Test the names in src/race/names.s by cause and effect: one field of the car is changed in the
running game, and what that does (and what it leaves alone) must be what the name says.

usage: name_poke.py <poke.npz>        (tools/name_record.py's)

The predictions were written from the code before the first recording, on Dinosaur Canyon. 13 of the
first 22 held and 8 failed: the notes of FRONT_GAIN, TOW_TIMER, GRIP_TIMER_3 and WHEELSPIN_TIMER were
wrong and are corrected, REAR_GAIN had shown nothing, and three comparisons ran into a wall. Those
were restated, with 3 more. On the next recording, National Park Speedway, 20 of the 25 held; the
other 5 were moments that can't show the change, because a limit decides there instead: each now
says when (REAR_GAIN has still never been seen to do anything, and stays a guess).
'plain' is the same moment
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
    'WHEELSPIN': lambda v: 0x3000,
    'BOG_TIMER': lambda v: 10,
    'FAST_START_TIMER': lambda v: 10,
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


def front_turn(car, before):
    """How far the front end's grip turns the car: CAR_FRONT_SLIP keeps 3/17 of its last value, so
    that is taken out first."""
    slip = (first(car.FRONT_SLIP) - 3 / 17 * first(before.FRONT_SLIP)) / (14 / 17)
    return slip + first(car.WHEEL_STEER) - first(car.REAR_SLIP)


def front_limit(car):
    """The most the front end can turn the car, in slide_step: the way the wheels point over the rear
    slip, divided by 2 up to 50 km/h and by 5 from 250 on (6 with a wheel)."""
    fast = (min(max(first(car.KMH), 50), 250) - 50) / 200
    return abs(first(car.WHEEL_STEER) - first(car.REAR_SLIP)) / (2 + 3 * fast)


@test('FRONT_GAIN', 'the front end turns the car 1.25 times as far (its angle comes in whole steps of 1/256 radian), and nothing of the '
      'rear end changes in that tick')
def _(p, c, b):
    if abs(front_turn(p, b)) < 250:
        return None, 'hardly turning'
    if 1.25 * abs(front_turn(p, b)) > front_limit(p):
        return None, f'at its limit: {abs(front_turn(p, b)):.0f} of {front_limit(p):.0f}'
    k, w = (abs(front_turn(x, b)) * 2 * np.pi / 65536 * 256 for x in (p, c))     # in steps
    rear = apart(p, c, ['REAR_SLIP', 'REAR_GRIP', 'REAR_LIMIT', 'SLIDE_RATE'])
    return abs(w - 1.25 * k) < 1.2 and not rear, f'{k:.1f} to {w:.1f} steps; of the rear changed: {rear}'


@test('REAR_GAIN', 'in a slide the car is turned back faster: CAR_SLIDE_RATE changes against the slide, and nothing of the '
      'front end but what follows from the rear slip')
def _(p, c, b):
    if abs(first(b.REAR_SLIP)) < 0x1000:
        return None, f'no slide; changed: {apart(p, c, ["SLIDE_RATE", "REAR_SLIP"], slice(0, 12))}'
    if abs(first(p.SLIDE_RATE)) == 512:
        return None, 'the rate is at its limit, 512'
    d = (first(c.SLIDE_RATE) - first(p.SLIDE_RATE)) * np.sign(first(b.REAR_SLIP))
    return d < 0 and not apart(p, c, ['FRONT_GRIP', 'FRONT_LIMIT', 'WHEEL_STEER']), \
        f'slide rate {first(p.SLIDE_RATE)} to {first(c.SLIDE_RATE)} at slip {first(b.REAR_SLIP)}'


@test('MOVE_SCALE', 'the car covers 1.5 times the distance at the same CAR_SPEED')
def _(p, c, b):
    k = np.hypot(first(c.MOVE_X), first(c.MOVE_Z)) / np.hypot(first(p.MOVE_X), first(p.MOVE_Z))
    return abs(k - 1.5) < .01 and not apart(p, c, ['SPEED']), f'{k:.4f} times'


@test('TOW_TIMER', 'the drag is 0.45 of what it was, for 20 ticks, and the car gets faster')
def _(p, c, b):
    k = c.DRAG / p.DRAG
    if any(first(getattr(p, f'SURFACE_{i}')) & 4 for i in (1, 2, 3, 4)):
        return None, f'on grass, whose drag is in it too; {k[0]:.2f} times'
    on = c.TOW_TIMER[:18] > 0
    return .44 < k[0] < .46 and on.all() and c.SPEED[18] > p.SPEED[18], f'{k[0]:.4f} times; speed {p.SPEED[18]} to {c.SPEED[18]}'


def until_touch(p, c):
    """The tick before either drive touches something (its impact or scrape ticks go up), 0 at least."""
    ups = [np.flatnonzero(np.diff(v) > 0) for car in (p, c) for v in (car.SCRAPE_TICKS, car.IMPACT_TICKS)]
    return min([int(u[0]) for u in ups if len(u)] + [len(p.KMH)])


def slower(p, c, at):
    """The changed car is slower at the tick, or at the last one before anything is touched."""
    at = min(at, until_touch(p, c) - 1)
    return at > 1 and c.SPEED[at] < p.SPEED[at], f'speed at tick {at} {p.SPEED[at]} to {c.SPEED[at]}'


def runs_down(name, start, gone):
    @test(name, f'goes down by one a tick from {start}; {gone[1]}')
    def _(p, c, b):
        v = getattr(c, name)
        # a new impact starts CAR_IMPACT_TICKS again, and new spin CAR_WHEELSPIN_TIMER once it is down to 4
        n = {'IMPACT_TICKS': min(start - 2, until_touch(p, c)), 'WHEELSPIN_TIMER': start - 5}.get(name, start - 2)
        ok = n > 2 and list(v[:n]) in ([start - i for i in range(n)], [start - 1 - i for i in range(n)])
        good, how = gone[0](p, c)
        return None if good is None else bool(ok and good), f'{list(map(int, v[:4]))}...; {how}'


runs_down('SPIN_OUT', 30, (lambda p, c: slower(p, c, 20), 'the car loses speed'))
runs_down('FLIP', 30, (lambda p, c: (abs(c.WHEEL_ANGLE[25]) <= abs(p.WHEEL_ANGLE[25]), f'wheels {p.WHEEL_ANGLE[25]} to {c.WHEEL_ANGLE[25]}'),
                       'the front wheels don\'t steer'))
runs_down('IMPACT_TICKS', 12, (lambda p, c: slower(p, c, 8), 'the car loses speed'))
runs_down('GRIP_TIMER_1', 10, (lambda p, c: ((c.DRIVE_FORCE[:8] <= p.DRIVE_FORCE[:8].max() * 1.02).all() and (c.DRIVE_FORCE[:8] < p.DRIVE_FORCE[:8]).any(),
                                             f'drive {p.DRIVE_FORCE[:8].max()} to {c.DRIVE_FORCE[:8].min()}'), 'the drive is cut within 8 ticks'))
runs_down('GRIP_TIMER_2', 10, (lambda p, c: ((c.SNAP_TICKS[:8] == 0).all(), f'snap {c.SNAP_TICKS[:8].max()}'), 'no snap runs'))
runs_down('GRIP_TIMER_3', 10, (lambda p, c: ((first(c.REAR_LIMIT) ^ first(p.REAR_LIMIT)) & 0xFFFF == 0 and
                                             (first(c.REAR_LIMIT) >> 16) % 65536 == (int(first(p.REAR_LIMIT) * 0x110CB) >> 16) % 65536,
                                             f'{first(p.REAR_LIMIT):08X} to {first(c.REAR_LIMIT) % 2 ** 32:08X}'),
                               'the rear limit is garbled: its high half is the low half of 1.067 times it'))
runs_down('GRIP_TIMER_4', 10, (lambda p, c: ((c.REAR_LIMIT[:8] >= p.REAR_LIMIT[:8]).all() and len(set(c.REAR_LIMIT[:8])) == 1,
                                             f'{first(p.REAR_LIMIT)} to {first(c.REAR_LIMIT)}'), 'the rear limit stands at its most'))


runs_down('BOG_TIMER', 10, (lambda p, c: (abs(first(c.REAR_LIMIT) / first(p.REAR_LIMIT) - .5) < .01 and first(c.SLOPE_FORCE) == 0,
                                          f'{first(c.REAR_LIMIT) / first(p.REAR_LIMIT):.4f} times'), 'the rear limit is halved'))
runs_down('FAST_START_TIMER', 10, (lambda p, c: (None if first(c.DRIVE_FORCE) <= 0 else first(c.SLOPE_FORCE) == -first(c.DRIVE_FORCE) and c.SPEED[8] > p.SPEED[8],
                                                 f'drive {first(c.DRIVE_FORCE)}, slope {first(c.SLOPE_FORCE)}, speed {p.SPEED[8]} to {c.SPEED[8]}'),
                                   'the drive pushes twice, and the car gets faster'))
runs_down('WHEELSPIN_TIMER', 20, (lambda p, c: (not apart(p, c, ['WHEELSPIN', 'WHEELSPIN_RPM', 'REAR_GRIP']), 'spin the same'),
                                  'by itself it makes no spin'))


@test('WHEELSPIN', 'it comes off the rear grip')
def _(p, c, b):
    if first(p.WHEELSPIN) > 0:
        return None, 'the wheels spin already'
    lost = first(p.REAR_GRIP) - first(c.REAR_GRIP)
    return lost > 0, f'rear grip {first(p.REAR_GRIP)} to {first(c.REAR_GRIP)}'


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
            if f'{m}/{change}' not in data:
                continue
            r = [N.Car(data[f'{m}/{x}'], CAR) for x in ('plain', change, 'before')]
            ok, how = f(*r)
            results.append(ok)
            lines.append(f'           {m}: {"-" if ok is None else "yes" if ok else "NO"}  {how}')
        seen = [bool(r) for r in results if r is not None]
        verdict = 'unseen' if not seen else 'holds' if all(seen) else 'FAILS'
        failed += verdict == 'FAILS'
        print(f'{verdict:6} {change}: {says}', *lines, sep='\n')
    for m in moments:
        if f'{m}/UNKNOWN_1BE' not in data:
            continue
        p, c = data[f'{m}/plain'], data[f'{m}/UNKNOWN_1BE']
        at = CAR - N.AT
        print(f'+1BE changed at {m}: car bytes that differ in 40 ticks:',
              [hex(i) for i in np.flatnonzero((p != c).any(0)[at:at + 0x1D8])][:20])
    print(f'{len(TESTS)} predictions, {failed} fail')


if __name__ == '__main__':
    main()
