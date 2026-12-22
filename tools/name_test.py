"""Test the names in src/race/names.s against races recorded from the running game: each name says
something about how its value must behave.

The first 57 were written before any recording was seen: 37 held, 9 went unseen and 11 failed on
the first four races. None of the 11 showed a wrong name; each said too little (a floor of -1, a
limit, a tick's delay), was worked out from the code and those races, and is written here as
restated, with 15 more. So those four races prove nothing about the restated ones or the 15: only
races recorded afterwards do.

usage: name_test.py <recording.npz> [...]
  A recording has a row a race tick, read late in the tick: 'vars' the bytes from 06051600 to
  060529C0. Several are tested one by one, then a name's verdict is taken over all of them:
    holds    the prediction held in every recording that exercised it
    FAILS    it didn't in at least one: the name, or what we think of it, is wrong
    unseen   no recording exercised it, so nothing is known
"""
import os
import re
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AT = 0x06051600
SETS = {m[1]: int(m[2], 16) for m in
        re.finditer(r'\.set (\w+), 0x([0-9A-Fa-f]+)', open(os.path.join(ROOT, 'src/race/names.s')).read())}
SIZE = {m[1]: m[2] for m in
        re.finditer(r'\.set (\w+), 0x[0-9A-Fa-f]+  /\* ([lwb])\b', open(os.path.join(ROOT, 'src/race/names.s')).read())}
TESTS = []


def test(names, says):
    def add(f):
        TESTS.append((names.split(), says, f))
        return f
    return add


class Rows:
    def __init__(self, race, base):
        self.race, self.base = race, base

    def __getattr__(self, name):
        """c.KMH: the field CAR_KMH of the car (or camera), signed, a value a tick."""
        full = self.prefix + name
        size = {'l': 4, 'w': 2, 'b': 1}[SIZE[full]]
        at = self.base - AT + SETS[full]
        return self.race[:, at:at + size].copy().view(f'>i{size}')[:, 0].astype(np.int64)


class Car(Rows):
    prefix = 'CAR_'


class Camera(Rows):
    prefix = 'CAM_'


def variable(race, name, size):
    at = SETS[name] - AT
    return race[:, at:at + size].copy().view(f'>i{size}')[:, 0].astype(np.int64)


def turn(a):
    """An angle's difference, -0x8000 to 0x7FFF."""
    return (np.asarray(a) + 0x8000) % 0x10000 - 0x8000


def share(ok, need, least=20):
    """None when fewer than least ticks say anything, else whether need of them agree."""
    ok = np.asarray(ok)
    if len(ok) < least:
        return None, f'{len(ok)} ticks'
    return bool(ok.mean() >= need), f'{ok.mean():.4f} of {len(ok)} (needs {need})'


def like(a, b, need, least=60, moved=1e-9):
    if len(a) < least or np.std(a) < moved or np.std(b) < moved:
        return None, 'no change to compare'
    r = np.corrcoef(a, b)[0, 1]
    return bool(r >= need), f'r = {r:.5f} (needs {need})'


def free(c):
    """Ticks where the car drives and nothing has hit it: mode the same as the most common one."""
    mode = np.bincount(c.MODE.clip(0, 63)).argmax()
    ok = (c.MODE == mode) & (c.IMPACT_TICKS == 0) & (c.SCRAPE_TICKS == 0) & (c.FLIP == 0)
    ok[0] = False
    ok[1:] &= ok[:-1]
    return ok


def step(a):
    return np.diff(a, prepend=a[:1])


def best(a, b, on, need, tol=0):
    """a equals b in the same tick, or in the tick before."""
    x = np.abs(a - b)[on] <= tol
    y = np.abs(a - np.roll(b, 1))[on] <= tol
    return max(share(x, need), share(y, need), key=lambda r: (r[0] is not None, r[0] or False, r[1]))


# ---- where the car is and where it goes

@test('CAR_MOVE_X CAR_MOVE_Z CAR_X CAR_Z', 'the position changes by CAR_MOVE_X and _Z')
def _(c, r):
    on = free(c) & (c.KMH > 5)
    a, b = best(step(c.X), c.MOVE_X, on, .95, 1), best(step(c.Z), c.MOVE_Z, on, .95, 1)
    return (None if a[0] is None else a[0] and b[0]), f'x {a[1]}; z {b[1]}'


@test('CAR_TRAVEL CAR_X CAR_Z', 'CAR_TRAVEL is the direction the position moves in')
def _(c, r):
    on = free(c) & (c.KMH > 30)
    if on.sum() < 60:
        return None, 'hardly moved'
    way = np.arctan2(step(c.X), step(c.Z))[on]
    fits = [np.abs(np.exp(1j * (way - s * c.TRAVEL[on] * 2 * np.pi / 65536)).mean()) for s in (1, -1)]
    return bool(max(fits) > .999), f'agreement {max(fits):.5f} (needs .999)'


@test('CAR_SPEED', 'the distance moved in a tick is CAR_SPEED times one constant')
def _(c, r):
    on = free(c) & (c.KMH > 30)
    if on.sum() < 60:
        return None, 'hardly moved'
    k = np.hypot(step(c.X), step(c.Z))[on] / c.SPEED[on]
    return bool(k.std() / k.mean() < .02), f'spread {k.std() / k.mean():.4f} (needs < .02), {k.mean():.4f}'


@test('CAR_KMH CAR_SPEED CAR_ACCEL', 'is the speed before this tick\'s CAR_ACCEL, x 108 / 65536, cut to a whole number')
def _(c, r):
    on = free(c) & (c.KMH > 5) & (c.KMH < 344)
    return share((((c.SPEED - c.ACCEL) * 108 >> 16) == c.KMH)[on], .99)


@test('CAR_DISTANCE', 'grows by CAR_KMH each tick')
def _(c, r):
    return best(step(c.DISTANCE), c.KMH, free(c) & (c.KMH > 5), .95, 1)


@test('CAR_ACCEL', 'CAR_SPEED changes by it each tick')
def _(c, r):
    return best(step(c.SPEED), c.ACCEL, free(c) & (c.KMH > 30), .9, 1)


@test('CAR_HEADING CAR_YAW', 'the drawn yaw is the heading cut to 16 bits')
def _(c, r):
    return share(turn(c.HEADING - c.YAW)[free(c) & (c.KMH > 5)] == 0, .95)


@test('CAR_HEADING_STEP CAR_HEADING CAR_STRAIGHT_TICKS', 'the heading changes by it, and by up to 0x28 more once the car '
      'has gone straight for 3 ticks')
def _(c, r):
    d = np.abs(turn(turn(step(c.HEADING)) - turn(c.HEADING_STEP)))
    return share((d <= np.where(c.STRAIGHT_TICKS >= 3, 0x28, 0))[free(c) & (c.HEADING_STEP != 0)], .99)


@test('CAR_TRAVEL_OFFSET CAR_TRAVEL CAR_HEADING', 'the direction of travel is the heading and it (turn_car then moves '
      'the heading up to 0x28 toward the travel)')
def _(c, r):
    return share(np.abs(turn(c.HEADING + c.TRAVEL_OFFSET - c.TRAVEL))[free(c) & (c.TRAVEL_OFFSET != 0)] <= 0x29, .95)


@test('CAR_REAR_SLIP', 'is the angle between the heading and the direction of travel (either sign, any scale)')
def _(c, r):
    on = free(c) & (c.KMH > 30)
    d = turn(c.HEADING - c.TRAVEL)[on]
    return max(like(d, c.REAR_SLIP[on], .95), like(-d, c.REAR_SLIP[on], .95), key=lambda v: str(v[0]))


@test('CAR_SLIDE_RATE CAR_REAR_SLIP', 'the slip angle changes by it')
def _(c, r):
    on = free(c) & (c.KMH > 30) & (c.SLIDE_RATE != 0)
    a, b = step(c.REAR_SLIP)[on], c.SLIDE_RATE[on]
    return like(a, b, .9)


@test('CAR_ROAD_DIR', 'a car that isn\'t steered or sliding travels along it')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (np.abs(c.STEER) < 20) & (np.abs(c.TRAVEL_OFFSET) < 0x100) & (c.STRAIGHT_TICKS > 0)
    if on.sum() < 60:
        return None, 'hardly moved'
    d = turn(c.ROAD_DIR - c.TRAVEL)[on]
    return share(np.minimum(np.abs(d), 0x8000 - np.abs(d)) < 0x1000, .95)


@test('CAR_BLOCK_DIR CAR_ROAD_DIR', 'the block\'s direction is near the road\'s')
def _(c, r):
    d = np.abs(turn(c.BLOCK_DIR - c.ROAD_DIR))[free(c) & (c.KMH > 5)]
    return share(np.minimum(d, 0x8000 - d) < 0x1000, .9)


@test('CAR_STRAIGHT_TICKS', 'goes up by one or starts again')
def _(c, r):
    d = step(c.STRAIGHT_TICKS)[1:]
    moved = d != 0
    return share((d[moved] == 1) | (c.STRAIGHT_TICKS[1:][moved] <= 1), .97)


# ---- attitude

@test('CAR_ROLL CAR_ROLL_SIN CAR_ROLL_COS', 'the two are the roll\'s sine and cosine, 16.16')
def _(c, r):
    on = free(c) & (c.KMH > 5)
    a = c.ROLL * 2 * np.pi / 65536
    out = []
    for lag in (0, 1):
        s, k = np.roll(np.sin(a), lag) * 65536, np.roll(np.cos(a), lag) * 65536
        out.append(share((np.abs(s - c.ROLL_SIN) < 200)[on] & (np.abs(k - c.ROLL_COS) < 200)[on], .95))
    return max(out, key=lambda v: str(v[0]))


@test('CAR_PITCH CAR_Y', 'on the road, the pitch goes with the climb')
def _(c, r):
    grass = (c.SURFACE_1 | c.SURFACE_2 | c.SURFACE_3 | c.SURFACE_4) & 4
    on = free(c) & (c.KMH > 60) & (grass == 0)
    if on.sum() < 60:
        return None, 'hardly moved'
    climb = (step(c.Y) / np.hypot(step(c.X), step(c.Z)).clip(1))[on]
    p = turn(c.PITCH)[on]
    return max(like(climb, p, .8), like(-climb, p, .8), key=lambda v: str(v[0]))


# ---- controls

@test('CAR_STEER CAR_LEFT_PRESSED CAR_RIGHT_PRESSED', 'left and right push CAR_STEER to opposite signs')
def _(c, r):
    l = c.STEER[(c.LEFT_PRESSED != 0) & (c.RIGHT_PRESSED == 0)]
    k = c.STEER[(c.RIGHT_PRESSED != 0) & (c.LEFT_PRESSED == 0)]
    if len(l) < 20 or len(k) < 20:
        return None, 'not steered both ways'
    return bool(np.sign(l.mean()) == -np.sign(k.mean()) and np.abs(c.STEER).max() <= 128), \
        f'left {l.mean():.0f}, right {k.mean():.0f}, at most {np.abs(c.STEER).max()}'


@test('CAR_STEER CAR_HEADING_STEP', 'the heading turns with the steering')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (np.abs(c.STEER) > 40) & (np.abs(c.SPIN_OUT) == 0)
    same = np.sign(c.STEER[on]) == np.sign(turn(c.HEADING_STEP)[on])
    return share(same if same.sum() * 2 > len(same) else ~same, .85)


@test('CAR_WHEEL_ANGLE CAR_STEER', 'the front wheels follow the steering')
def _(c, r):
    on = free(c)
    a, s = c.WHEEL_ANGLE[on], c.STEER[on]
    return max(like(a, s, .9), like(-a, s, .9), key=lambda v: str(v[0]))


@test('CAR_WHEEL_STEER CAR_WHEEL_ANGLE', 'is -CAR_WHEEL_ANGLE / 8')
def _(c, r):
    return best(c.WHEEL_STEER, -(c.WHEEL_ANGLE >> 3), free(c) & (c.WHEEL_ANGLE != 0), .9, 2)


@test('CAR_THROTTLE CAR_GAS_PRESSED', '0 to 255, up while the gas is pressed and down while it isn\'t')
def _(c, r):
    d, g = step(c.THROTTLE), c.GAS_PRESSED != 0
    moved = d != 0
    lo, hi = c.THROTTLE.min(), c.THROTTLE.max()
    s = share(((d > 0) == g)[moved], .9)
    return (s[0] if s[0] is None else s[0] and lo >= 0 and hi <= 255), f'{s[1]}, {lo} to {hi}'


@test('CAR_BRAKE CAR_BRAKE_PRESSED CAR_RPM', '0 to 255, up while the brake is pressed and down while it isn\'t; and 255 when '
      'the engine is at its limit of 8500 rpm')
def _(c, r):
    d, g = step(c.BRAKE), c.BRAKE_PRESSED != 0
    limit = (c.BRAKE == 255) & ~g
    moved = (d != 0) & ~limit & ~np.roll(limit, 1)
    lo, hi = c.BRAKE.min(), c.BRAKE.max()
    s = share(((d > 0) == g)[moved], .9, 10)
    return (s[0] if s[0] is None else s[0] and lo >= 0 and hi <= 255), f'{s[1]}, {lo} to {hi}'


@test('CAR_THROTTLE_RAW', '56 to 188')
def _(c, r):
    if np.ptp(c.THROTTLE_RAW) == 0:
        return None, 'never moved'
    lo, hi = c.THROTTLE_RAW.min(), c.THROTTLE_RAW.max()
    return bool(lo >= 56 and hi <= 188), f'{lo} to {hi}'


@test('CAR_FRONT_BRAKE CAR_REAR_BRAKE CAR_BRAKE', 'both only when braking, the front half as much again')
def _(c, r):
    on = (c.FRONT_BRAKE != 0) & free(c)
    if on.sum() < 20:
        return None, f'{on.sum()} ticks'
    k = np.abs(c.FRONT_BRAKE[on] / np.where(c.REAR_BRAKE[on] == 0, 1, c.REAR_BRAKE[on]))
    quiet = (c.FRONT_BRAKE[(c.BRAKE == 0) & (np.roll(c.BRAKE, 1) == 0)] == 0).mean()
    return bool(abs(np.median(k) - 1.5) < .05 and quiet > .97), f'ratio {np.median(k):.3f}, none at rest {quiet:.3f}'


# ---- engine

@test('CAR_GEAR CAR_RPM CAR_SPEED', 'the revs over the speed are one constant a gear, less in each higher gear')
def _(c, r):
    on = free(c) & (c.KMH > 40) & (c.RPM > 0) & (c.SHIFT_TIMER == 0) & (step(c.GEAR) == 0)
    k, lo, hi = {}, c.GEAR.min(), c.GEAR.max()
    for g in range(4):
        v = (c.RPM / np.where(c.SPEED == 0, 1, c.SPEED))[on & (c.GEAR == g)]
        if len(v) >= 20:
            k[g] = np.median(v), (np.abs(v / np.median(v) - 1) < .03).mean()
    if len(k) < 2:
        return None, 'one gear only'
    m = [v[0] for v in k.values()]
    return bool(lo >= 0 and hi <= 3 and all(a > b for a, b in zip(m, m[1:])) and min(v[1] for v in k.values()) > .9), \
        ', '.join(f'{g + 1}: {v[0]:.5f} ({v[1]:.3f})' for g, v in k.items())


@test('CAR_ENGINE_RPM CAR_RPM CAR_WHEELSPIN_RPM CAR_GEAR', 'outside a gear change: moves toward the last tick\'s CAR_RPM + '
      'CAR_WHEELSPIN_RPM by at most 800, 400, 200, 200 a tick in 1st to 4th, 0 to 8500')
def _(c, r):
    was, goal = np.roll(c.ENGINE_RPM, 1), np.roll(c.RPM + c.WHEELSPIN_RPM, 1)
    most = np.array([800, 400, 200, 200])[np.clip(c.GEAR, 0, 3)]
    on = free(c) & (c.KMH > 40) & (c.SHIFT_TIMER == 0) & (np.roll(c.SHIFT_TIMER, 1) == 0)
    return share(((was + np.clip(goal - was, -most, most)).clip(0, 8500) == c.ENGINE_RPM)[on], .99)


@test('CAR_SHIFT_TIMER CAR_GEAR', 'above 0 after a shift up, below 0 after one down')
def _(c, r):
    d = step(c.GEAR)
    at = np.flatnonzero(d)
    at = at[(at > 1) & (at < len(d) - 3) & free(c)[at]]
    if len(at) < 3:
        return None, f'{len(at)} shifts'
    return share([np.sign(c.SHIFT_TIMER[i - 1:i + 3].sum()) == np.sign(d[i]) for i in at], .9, 3)


# ---- tyres

@test('CAR_FRONT_GRIP CAR_REAR_GRIP CAR_STEER', 'never above 1.0, and 1.0 at the front when the car just rolls straight')
def _(c, r):
    on = free(c) & (c.KMH > 60)
    if on.sum() < 60:
        return None, 'hardly moved'
    top = max(c.FRONT_GRIP[on].max(), c.REAR_GRIP[on].max())
    calm = on & (c.FRONT_BRAKE == 0) & (np.abs(c.FRONT_LATERAL) * 4 < c.FRONT_LIMIT)
    s = share(c.FRONT_GRIP[calm] == 0x10000, .95)
    return (s[0] if s[0] is None else s[0] and top <= 0x10000), f'{s[1]}, at most {top / 65536:.3f}'


@test('CAR_FRONT_GRIP CAR_FRONT_LATERAL CAR_FRONT_LIMIT', 'below 1.0 only when the force is a good part of the limit')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (c.FRONT_GRIP < 0xF000) & (c.FRONT_LIMIT > 0)
    return share((np.abs(c.FRONT_LATERAL) + np.abs(c.FRONT_BRAKE) + np.abs(c.DRAG))[on] > c.FRONT_LIMIT[on] // 2, .9)


@test('CAR_FRONT_MASS CAR_REAR_MASS CAR_FRONT_LATERAL CAR_REAR_LATERAL', 'the two lateral forces are in the ratio of the two')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (np.abs(c.REAR_LATERAL) > 0x4000) & (c.REAR_MASS != 0)
    k = c.FRONT_LATERAL[on] / c.REAR_LATERAL[on] / (c.FRONT_MASS[on] / c.REAR_MASS[on])
    return share(np.abs(k - 1) < .03, .9)


@test('CAR_SURFACE_1 CAR_SURFACE_2 CAR_SURFACE_3 CAR_SURFACE_4',
      'going forward, the front wheels (1, 2) reach new ground before the rear ones (3, 4)')
def _(c, r):
    f = np.stack([c.SURFACE_1, c.SURFACE_2], 1)
    b = np.stack([c.SURFACE_3, c.SURFACE_4], 1)
    out = []
    for i in np.flatnonzero((c.KMH > 30) & (np.abs(turn(c.HEADING - c.TRAVEL)) < 0x1000)):
        if i < 6 or i + 6 >= len(f) or (f[i] == f[i - 1]).all():
            continue
        s = set(f[i]) - set(f[i - 6:i].ravel()) - set(b[i - 6:i].ravel())
        for v in s:         # ground that is new to the car
            out.append(True)
    for i in np.flatnonzero((c.KMH > 30) & (np.abs(turn(c.HEADING - c.TRAVEL)) < 0x1000)):
        if i < 6 or (b[i] == b[i - 1]).all():
            continue
        s = set(b[i]) - set(f[i - 6:i + 1].ravel()) - set(b[i - 6:i].ravel())
        out += [False] * len(s)
    return share(out, .8, 5)


# ---- timers: once set, down by one a tick (towards 0)

def counts_down(name):
    @test('CAR_' + name, 'a timer: goes down by one a tick to where it rests, unless what set it sets it again')
    def _(c, r):
        v = getattr(c, name)
        v = np.abs(v) if name == 'SHIFT_TIMER' else v
        rest = v.min() if (v == v.min()).mean() > .2 else 0
        a, b = v[:-1], v[1:]
        run = a > rest
        if run.sum() < 10 or v.max() == rest:
            return None, 'never set'
        again = (b >= a)
        tops = np.unique(b[run & again])
        good = b[run & ~again] == a[run & ~again] - 1
        # set again only ever to a few values, and it does run down somewhere
        ok = len(good) and good.mean() >= .95 and (len(tops) <= 3 or again[run].mean() < .1)
        return bool(ok), f'{good.mean() if len(good) else 0:.3f} of {len(good)}; set again {int(again[run].sum())} times to {tops[:4]}'


for n in ('SPIN_OUT FLIP SHIFT_TIMER IMPACT_TICKS WHEELSPIN_TIMER BRAKE_LOCK_TIMER TOW_TIMER SCRAPE_TICKS '
          'GRIP_TIMER_1 GRIP_TIMER_2 GRIP_TIMER_3 GRIP_TIMER_4 BOG_TIMER FAST_START_TIMER SNAP_TICKS '
          'SOUND_TIMER').split():
    counts_down(n)


@test('CAR_SLIP_CAP_TICKS CAR_REAR_SLIP', 'running only when the rear slip has just been at its limit, 0x3400')
def _(c, r):
    run = c.SLIP_CAP_TICKS > 0
    near = np.abs(c.REAR_SLIP) == 0x3400
    for k in range(1, 9):
        near |= np.roll(np.abs(c.REAR_SLIP) == 0x3400, k)
    return share(near[run], .99, 5)


@test('CAR_IMPACT_TICKS_WAS CAR_IMPACT_TICKS', 'is the tick before\'s CAR_IMPACT_TICKS')
def _(c, r):
    on = (c.IMPACT_TICKS > 0) | (np.roll(c.IMPACT_TICKS, 1) > 0)
    on[0] = False
    return best(c.IMPACT_TICKS_WAS, c.IMPACT_TICKS, on, .9)


@test('CAR_IMPACT_TICKS CAR_KMH', 'an impact starts with speed lost faster than any braking')
def _(c, r):
    at = np.flatnonzero((c.IMPACT_TICKS[1:] > 0) & (c.IMPACT_TICKS[:-1] == 0) & (c.KMH[:-1] > 60)) + 1
    at = at[(at > 1) & (at < len(c.KMH) - 2)]
    d = step(c.KMH)
    usual = np.percentile(d[free(c)], 1) if free(c).sum() > 100 else -3
    return share([d[i - 1:i + 3].min() < min(usual, -3) for i in at], .8, 3)


# ---- lap and race

@test('CAR_LAPS CAR_SECTOR', 'the sector goes up within a lap and starts again when CAR_LAPS goes up')
def _(c, r):
    on = free(c) & (c.KMH > 60)
    d = step(c.SECTOR)
    up, new = share((d[on & (step(c.LAPS) == 0) & (d != 0)] > 0), .95), np.flatnonzero(step(c.LAPS) > 0)
    if up[0] is None or not len(new):
        return None, 'no whole lap'
    wraps = [d[max(i - 3, 0):i + 4].min() < -10 for i in new]
    return bool(up[0] and np.mean(wraps) > .7), f'{up[1]}; starts again in {sum(wraps)} of {len(wraps)} laps'


@test('RACE_CLOCK', 'goes down by one about every 30 ticks')
def _(c, r):
    v = variable(r, 'RACE_CLOCK', 2)
    at = np.flatnonzero(np.diff(v) == -1)
    if len(at) < 5:
        return None, f'{len(at)} seconds'
    return bool(abs(np.median(np.diff(at)) - 30) <= 1), f'median {np.median(np.diff(at)):.0f} ticks'


@test('START_COUNTDOWN', 'goes down by one a tick, and the car stands until it ends')
def _(c, r):
    v = variable(r, 'START_COUNTDOWN', 2)
    d = np.diff(v)
    run = (v[:-1] > 0) & (d <= 0)
    if run.sum() < 20:
        return None, 'no start'
    s = share(d[run] == -1, .9)
    return bool(s[0] and c.KMH[:-1][run][:-5].max() <= 1), f'{s[1]}, {c.KMH[:-1][run].max()} km/h at most'


@test('CAR_PLACE RACE_PLACE', 'the same place, 1 to 40, in a race against the computer')
def _(c, r):
    v = variable(r, 'RACE_PLACE', 1)
    if not v.any():
        return None, 'not such a race'
    s = share(v == c.PLACE, .95)
    return bool(s[0] and v.min() >= 1 and v.max() <= 40), f'{s[1]}, {v.min()} to {v.max()}'


@test('CAR_FLIPS CAR_FLIP', 'goes up by one when a flip starts')
def _(c, r):
    at = np.flatnonzero((c.FLIP[1:] > 0) & (c.FLIP[:-1] == 0)) + 1
    return share([c.FLIPS[min(i + 1, len(c.FLIPS) - 1)] == c.FLIPS[i - 1] + 1 for i in at], .9, 1)


@test('CAMERAS CAM_AT_X CAM_AT_Z', 'the point the camera is set from is the car\'s position')
def _(c, r):
    m = Camera(r, SETS['CAMERAS'])
    on = free(c) & (c.KMH > 5)
    x, z = best(m.AT_X, c.X, on, .95), best(m.AT_Z, c.Z, on, .95)
    return (None if x[0] is None else x[0] and z[0]), f'x {x[1]}; z {z[1]}'


@test('CAM_YAW', 'the camera turns with the car')
def _(c, r):
    m = Camera(r, SETS['CAMERAS'])
    on = free(c) & (c.KMH > 60)
    if on.sum() < 60:
        return None, 'hardly moved'
    f = max(np.abs(np.exp(1j * (m.YAW[on] - s * c.YAW[on]) * 2 * np.pi / 65536).mean()) for s in (1, -1))
    return bool(f > .95), f'agreement {f:.4f} (needs .95)'


@test('CAR_PLAYER', '0 in the first car, 1 in the second')
def _(c, r):
    v = Car(r, SETS['CAR_2']).PLAYER
    if not v.any():
        return None, 'one player'
    return bool((c.PLAYER == 0).all() and (v == 1).mean() > .9), ''


# ---- added after the first recordings

@test('CAR_FRONT_SLIP CAR_REAR_SLIP CAR_WHEEL_STEER CAR_HEADING_STEP',
      'the front end goes the way the wheels point plus the front slip, the rear end by the rear slip, and the car turns by '
      'speed x the difference (slips under 11 degrees; past that the code\'s arctangents bend it)')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (c.SPIN_OUT == 0) & (np.abs(c.FRONT_SLIP) < 0x800) & (np.abs(c.REAR_SLIP) < 0x800)
    a = 2 * np.pi / 65536
    way = c.SPEED * (np.sin((c.WHEEL_STEER + c.FRONT_SLIP) * a) - np.sin(c.REAR_SLIP * a))
    return like(way[on], turn(c.HEADING_STEP)[on], .98)


@test('CAR_THROTTLE CAR_THROTTLE_SCALED CAR_THROTTLE_RAW', 'the pedal in use is the scaled one, and that goes with the raw one, which is full from 184')
def _(c, r):
    on = free(c) & (c.SPIN_OUT == 0)
    x = like(c.THROTTLE_SCALED[on], c.THROTTLE_RAW[on].clip(0, 184), .97)
    return (None if x[0] is None else x[0] and (c.THROTTLE == c.THROTTLE_SCALED)[on].mean() > .95), x[1]


@test('CAR_BRAKE_SCALED CAR_BRAKE_RAW', 'goes with the raw brake, 56 at rest')
def _(c, r):
    x = like(c.BRAKE_SCALED, c.BRAKE_RAW, .97)
    return (None if x[0] is None else x[0] and c.BRAKE_RAW.min() == 56), x[1]


@test('CAR_FRONT_WHEEL_TURN CAR_KMH', 'turns with the speed')
def _(c, r):
    on = free(c) & (c.KMH > 5) & (c.BRAKE == 0)
    if on.sum() < 60:
        return None, 'hardly moved'
    return share((step(c.FRONT_WHEEL_TURN) != 0)[on], .95)


@test('CAR_REAR_WHEEL_TURN CAR_FRONT_WHEEL_TURN CAR_WHEELSPIN_TIMER', 'turns as the front does unless the wheels spin')
def _(c, r):
    on = free(c) & (c.KMH > 5) & (c.WHEELSPIN_TIMER == 0) & (c.BRAKE_LOCK_TIMER == 0) & (c.SPIN_OUT == 0)
    on &= np.roll(on, 1)
    return share(np.abs(turn(step(c.REAR_WHEEL_TURN) - step(c.FRONT_WHEEL_TURN)))[on] <= 1, .95)


@test('CAR_WHEELSPIN_RPM CAR_WHEELSPIN_TIMER', 'extra rpm only while the wheels spin')
def _(c, r):
    on = c.WHEELSPIN_RPM > 0
    return share((c.WHEELSPIN_TIMER > 0)[on], .9)


@test('CAR_RPM_OVER CAR_RPM', 'above 0 only at the rpm limit')
def _(c, r):
    return share((c.RPM == 8500)[c.RPM_OVER > 0], .9, 5)


@test('CAR_DRIVE_FORCE CAR_THROTTLE', 'pushes only with the gas on')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (c.THROTTLE == 0) & (np.roll(c.THROTTLE, 1) == 0) & (np.roll(c.THROTTLE, 2) == 0)
    return share(c.DRIVE_FORCE[on] <= 0, .95)


@test('CAR_DRAG CAR_KMH', 'on the road and out of the slipstream one speed has one drag, and a higher speed more')
def _(c, r):
    grass = (c.SURFACE_1 | c.SURFACE_2 | c.SURFACE_3 | c.SURFACE_4) & 4
    calm = (grass == 0) & (c.TOW_TIMER == 0)
    on = free(c) & (c.KMH > 10) & calm & np.roll(calm, 1)
    if on.sum() < 60:
        return None, 'hardly moved'
    pairs = np.unique(np.stack([c.KMH[on], c.DRAG[on]]), axis=1)
    speeds = np.unique(pairs[0])
    return bool(len(speeds) == pairs.shape[1] and (np.diff(pairs[1]) >= 0).all()), \
        f'{len(speeds)} speeds, {pairs.shape[1]} drags'


@test('CAR_SLOPE_FORCE CAR_PITCH', 'the sine of the last tick\'s pitch x one constant uphill, twice that downhill')
def _(c, r):
    on = free(c) & (c.KMH > 60) & (c.BOG_TIMER == 0) & (c.FAST_START_TIMER == 0)
    s = np.roll(np.sin(c.PITCH * 2 * np.pi / 65536), 1)
    up, down = on & (s > .02), on & (s < -.02)
    if up.sum() < 20 or down.sum() < 20:
        return None, 'no hills'
    a, b = np.median(c.SLOPE_FORCE[up] / s[up]), np.median(c.SLOPE_FORCE[down] / s[down])
    x, y = like(s[up], c.SLOPE_FORCE[up], .99, 20), like(s[down], c.SLOPE_FORCE[down], .99, 20)
    return bool(x[0] and y[0] and abs(b / a - 2) < .1), f'up {x[1]}, down {y[1]}, {b / a:.2f} times'


@test('CAR_BLOCK_NUMBER', 'goes from block to block, one or two on at a time')
def _(c, r):
    d = step(c.BLOCK_NUMBER)[free(c) & (c.KMH > 5)]
    d = d[d != 0]
    return share((np.abs(d) <= 3) | (np.abs(d) > 60), .95)


@test('CAR_GEAR_WANTED CAR_GEAR CAR_MANUAL', 'with manual gears the gear is the one asked for')
def _(c, r):
    if not c.MANUAL.all():
        return None, 'automatic'
    return share((c.GEAR == c.GEAR_WANTED) | (c.GEAR == np.roll(c.GEAR_WANTED, 1)), .97)


@test('CAR_IMPACT_DIR CAR_IMPACT_TICKS CAR_TRAVEL', 'the car travels that way during an impact')
def _(c, r):
    on = (c.IMPACT_TICKS > 2)
    return share(np.abs(turn(c.IMPACT_DIR - c.TRAVEL))[on] <= 2, .9)


@test('CAR_CAMERA_YAW CAR_HEADING', 'stays near the heading')
def _(c, r):
    on = free(c) & (c.KMH > 60)
    return share(np.abs(turn(c.CAMERA_YAW - c.HEADING))[on] < 0x1800, .95)


def main():
    recordings = {os.path.basename(p): np.load(p)['vars'] for p in sys.argv[1:]}
    verdicts, bad = {}, 0
    for names, says, f in TESTS:
        found = []
        for name, race in recordings.items():
            with np.errstate(all='ignore'):
                found.append((name, *f(Car(race, SETS['CARS']), race)))
        seen = [x[1] for x in found if x[1] is not None]
        verdict = 'unseen' if not seen else 'holds' if all(seen) else 'FAILS'
        bad += verdict == 'FAILS'
        print(f'{verdict:7}{" ".join(names)}: {says}')
        for name, ok, why in found:
            print(f'           {name}: {"-" if ok is None else "yes" if ok else "NO"}  {why}')
        for n in names:
            verdicts.setdefault(n, set()).add(verdict)
    names = [n for n in SETS if n.startswith('CAR_') and n != 'CAR_2']
    untested = [n for n in names if n not in verdicts or verdicts[n] == {'unseen'}]
    print(f'\n{len(TESTS)} predictions, {bad} fail; {len(names) - len(untested)} of the car\'s {len(names)} '
          f'fields took part in one. Not tested: {" ".join(untested)}')
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
