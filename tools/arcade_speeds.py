"""How fast the computer's cars run where, for src/race/ai/arcade_ai.c: writes src/race/ai/arcade_speeds.h
and, for the main program, src/main/tables/racing_lines.s.

    python tools/arcade_speeds.py [ARCADE_DIR] [LINES_DIR]

The arcade's three courses lie at the same coordinates as CCE's versions of them. Each has eight paths with a speed at
each point; a point of CCE's path gets the mean of the nearest points of the eight, and each of the eight a share of it,
by how long a lap of it takes. The lines differ by up to 6%, which is what strings the arcade's field out (Seaside's bends are wider in CCE, up to 70 m
off, so the search keeps to the same share of the lap). National Park and Desert City aren't in the arcade: they get the speeds of the bot's
laps, braking into the corners where the bot hit the wall (new_speeds), times SCALES, and each car's share of that is what it has of the
quickest car's on Dinosaur Canyon (field), which has as many cars. LINES_DIR (build/ai_scripts/laps) has those as x, z, km/h, a row a point.
ARCADE_DIR has the ROM's chips put together (docs/arcade_ai.md). The build reads those two files only."""
import csv
import math
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from i960dis import Rom  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KMH = 0.00434028                # the arcade's metres a tick for 1 km/h
FULL = 1.44965 / KMH            # the grid speed that takes the path's as it is
GRID, GRID_CARS = 0x0281E3D4, 40
ARCADES = {0: 0, 1: 2, 2: 1}    # CCE's course: the arcade's
# Of each course's eight lines, the ones that differ: the others are the same line at another speed
LINES_KEPT = {0: (0, 1, 2, 5, 7), 1: (0, 1, 2, 3, 4, 5, 6, 7), 2: (0, 1, 2, 4, 5, 6)}
SCALES = {3: 1.36, 4: 1.12}   # what the bot's speeds are multiplied by
TOP = 342                       # km/h: about what a player who does National Park in 3:36 runs at outside its hairpin
# Where the bot runs into the wall on its way out of a corner, points of the path: it goes in at full speed and comes out
# at 110 km/h. And a point where it only scrapes one.
WALLS = {3: (103,), 4: (50, 68, 102, 128, 157, 174)}
SCRAPES = {3: (66,), 4: ()}
# How fast the arcade's cars take a corner by its radius over 60 m of road, metres and km/h: Sea-Side's and Dinosaur Canyon's
CORNERS = ((36, 135), (48, 150), (58, 175), (65, 195), (80, 225), (100, 240), (140, 270), (200, 300))
CORNER_SCALES = {3: 1.05, 4: 1.05}
HAIRPIN = 56                    # metres: below it the whole corner has that speed, above it only the part by the wall
# What the bot's car gains on a free road at a speed, km/h a metre
GAINS = ((110, 0.5), (150, 0.5), (170, 0.4), (190, 0.3), (210, 0.22), (230, 0.2), (250, 0.16), (270, 0.12), (290, 0.1), (320, 0.06))
BRAKING = 2.6                   # km/h a tick; ai_speed_step brakes by 2.94 at most
# How much longer the arcade's cars take for a lap than ours do at the paper speeds, for each of the eight lines: neither
# game's cars drive just the length of their path (the arcade's 0.6 to 0.7% more, ours 0.6% less). From whole races of both.
DRIVEN = {0: (0.9957, 0.9953, 0.9964, 0.9954, 0.9963, 0.9954, 0.9962, 0.9945)}
LINES = ['t7', 'dino', 'sea', 'np', 'desert']


def cce_path(course):
    d = open(os.path.join(ROOT, 'extracted', 'cce', 'DAYTONA', f'OTLINE{course}.BIN'), 'rb').read()
    first, second = struct.unpack('>I', d[:4])[0], struct.unpack('>I', d[4:8])[0]
    return d, first, second


def points_of(course, count):
    d, first, _ = cce_path(course)
    return [tuple(v / 65536 for v in struct.unpack('>3i', d[first + 24 * i:first + 24 * i + 12])) for i in range(count)]


def apart(p, x, z):
    return math.hypot(p[0] - x, p[1] - z)


def along(path, points):
    """The path's nearest point to each of points, looked for where that share of the lap is, 6% of it either way"""
    def lengths(line):
        total = [0]
        for i, p in enumerate(line):
            q = line[(i + 1) % len(line)]
            total.append(total[-1] + math.hypot(p[0] - q[0], p[1] - q[1]))
        return [t / total[-1] for t in total[:-1]]

    # both start at the start line
    mine, theirs = lengths([(x, z) for x, _, z in points]), lengths(path)
    out = []
    for (x, _, z), share in zip(points, mine):
        out.append(min((p for p, t in zip(path, theirs) if abs((t - share + 0.5) % 1 - 0.5) < 0.06), key=lambda p: apart(p, x, z)))
    return out


def across(course, near):
    """The arcade's lines (LINES_KEPT), at every second point: metres from the middle of CCE's path, 1/8. Seaside's road isn't where CCE's is, so there from the middle of the eight."""
    d, first, _ = cce_path(course)
    out = []
    for i in range(0, len(near[0]), 2):
        x, _, z, _, _, _, _, yaw, _ = struct.unpack('>3i2h2Hhh', d[first + 24 * i:first + 24 * i + 24])
        yaw *= math.pi / 32768
        at = [(p[i][0] - x / 65536) * math.cos(yaw) + (p[i][1] - z / 65536) * math.sin(yaw) for p in near]
        middle = (min(at) + max(at)) / 2 if course == 2 else 0
        out.append([max(-128, min(127, round(8 * (at[k] - middle)))) for k in range(8)])
    return out


def lap_time(path):
    """Hours, times 1000, for a lap of a path at its speeds"""
    return sum(apart(path[i - 1], p[0], p[1]) / p[2] for i, p in enumerate(path))


def between(table, x):
    """The value at x of a table of (x, value), straight lines between"""
    if x <= table[0][0]:
        return table[0][1]
    for (a, va), (b, vb) in zip(table, table[1:]):
        if x < b:
            return va + (vb - va) * (x - a) / (b - a)
    return table[-1][1]


def radii(points, span=60):
    """How tight the path is at each point: metres of radius, over span metres of road"""
    count = len(points)
    steps = [(b[0] - a[0], b[2] - a[2]) for a, b in zip(points, points[1:] + points[:1])]
    at, headings = [0], [math.atan2(*steps[0])]
    for i in range(3 * count):
        at.append(at[-1] + math.hypot(*steps[i % count]))
        turn = math.atan2(*steps[(i + 1) % count]) - headings[-1]
        headings.append(headings[-1] + (turn + math.pi) % (2 * math.pi) - math.pi)
    middles = [(a + b) / 2 for a, b in zip(at, at[1:])]
    heading = list(zip(middles, headings))
    return [span / max(abs(between(heading, at[count + i] + span / 2) - between(heading, at[count + i] - span / 2)), 0.006)
            for i in range(count)]


def new_speeds(course, lap):
    """The speeds for a course the arcade hasn't got: the bot's lap, but where it ran into a wall the cars brake into the
    corner, are slowest in the middle of it and speed up from there, as fast as the bot's car can"""
    points, count, scale = points_of(course, len(lap)), len(lap), SCALES[course]
    steps = [math.hypot(b[0] - a[0], b[2] - a[2]) for a, b in zip(points, points[1:] + points[:1])]
    tight, speed = radii(points), [v * scale for v in lap]
    for i in SCRAPES[course]:
        speed[i] = (speed[i - 1] + speed[i + 1]) / 2
    for wall in WALLS[course]:
        corner = range(wall - 9, wall + 1) if min(tight[wall - 8:wall + 1]) < HAIRPIN else range(wall - 4, wall + 3)
        most = {i: CORNER_SCALES[course] * between(CORNERS, tight[i]) for i in corner if tight[i] < 120}
        # from the wall on the bot is still getting its speed back, until it next brakes
        speed[wall - 1] = max(speed[wall - 2:wall])
        i = wall
        while i == wall or lap[i % count] >= lap[(i - 1) % count] - 3:
            speed[i % count] = 999
            i += 1
        for i, v in most.items():
            speed[i] = min(speed[i], v)
    for i in range(2 * count):
        a, b = i % count, (i + 1) % count
        speed[b] = min(speed[b], speed[a] + scale * between(GAINS, speed[a] / scale) * steps[a])
    for i in reversed(range(2 * count)):
        a, b = i % count, (i + 1) % count
        speed[a] = min(speed[a], speed[b] + BRAKING * 108 / speed[b] * steps[a])
    return [min(v, TOP) for v in speed]


def field(speeds, shares, grid, paths):
    """How fast each car laps a course, to the quickest: its own speed on its line"""
    pace = [g * shares[p] / sum(1 / v[p] for v in speeds) for g, p in zip(grid, paths)]
    return [v / max(pace) for v in pace]


SHARE = 16384
SLOWEST_POINT = 72      # km/h: the lines' speeds are kept from it on, so that each fits a byte


def main():
    arcade = Rom(sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'external_resources', 'daytona_arcade'))
    lines = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, 'build', 'ai_scripts', 'laps')
    f = arcade.f32
    counts = [128, 300, 342, 135, 227]      # points of CCE's paths: DAT_06050160's first word a course
    speeds, laps, lines_of, line_speeds, kept, shares = {}, {}, {}, {}, {}, {}
    for c in range(5):
        with open(os.path.join(lines, LINES[c] + '.csv')) as file:
            lap = [(int(r['x']) / 65536, int(r['z']) / 65536, float(r['kmh'])) for r in csv.DictReader(file)]
        laps[c] = [v for _, _, v in lap]
        assert len(lap) == counts[c]
    for c, a in ARCADES.items():
        head = arcade.u32(0x4770 + 4 * a)
        table = arcade.u32(head + 16)
        paths = []
        for k in range(8):
            at, n = arcade.u32(table + 8 * k), arcade.u32(table + 8 * k + 4)
            paths.append([(f(at + 28 * i), f(at + 28 * i + 8), f(at + 28 * i + 12) / KMH) for i in range(n)])
        points = points_of(c, counts[c])
        near = [along(p, points) for p in paths]
        far = max(min(apart(p[i], x, z) for p in near) for i, (x, _, z) in enumerate(points))
        assert far < 70, f'the paths do not lie on each other: {far:.0f} m'
        times = [lap_time(p) for p in paths]
        # the eight's speeds at every second point, and what makes a lap at them take as long as the arcade's lap
        own = [[p[i][2] for i in range(0, len(points), 2)] for p in near]
        mean = [sum(p[i][2] for p in near) / 8 for i in range(len(points))]
        lap = sum(1 / v for v in mean) / (8 / sum(min(times) / t for t in times))        # the fastest's
        shares[c] = [lap / (min(times) / t * d) for t, d in zip(times, DRIVEN.get(c, (1,) * 8))]
        shares[c] = [round(SHARE * sum(2 / (a + b) + 1 / a for a, b in zip(v, v[1:] + v[:1])) / t) for v, t in zip(own, shares[c])]
        line_speeds[c] = [[round(v[i]) - SLOWEST_POINT for v in own] for i in range(len(own[0]))]
        assert all(0 <= v < 256 for p in line_speeds[c] for v in p)
        speeds[c] = mean
        lines_of[c] = across(c, near)
        kept[c] = [next(i for i, k in enumerate(LINES_KEPT[c]) if all(p[k] == p[line] for p in lines_of[c])) for line in range(8)]
        assert all(p[LINES_KEPT[c][k]] == p[line] for p in line_speeds[c] for line, k in enumerate(kept[c])), 'one line, two speeds'
        lines_of[c] = [[p[k] for k in LINES_KEPT[c]] for p in lines_of[c]]
        line_speeds[c] = [[p[k] for k in LINES_KEPT[c]] for p in line_speeds[c]]
    for c in (3, 4):
        speeds[c] = new_speeds(c, laps[c])
        lap = list(zip(speeds[c], points_of(c, counts[c])))
        took = sum(2 * math.hypot(q[0] - p[0], q[2] - p[2]) / (v + w) for (v, p), (w, q) in zip(lap, lap[1:] + lap[:1])) * 3.6
        print(f'{LINES[c]}: a lap at its speeds takes {took:.2f} s')
    for c in range(5):
        print(f'{LINES[c]}: {min(speeds[c]):.0f} to {max(speeds[c]):.0f}, mean {sum(speeds[c]) / counts[c]:.0f} km/h; the bot {sum(laps[c]) / counts[c]:.0f}')
    # CCE's first car is the arcade's second: the arcade's first is a player's
    grid = [min(255, round(256 * f(GRID + 48 * i + 40) / FULL)) for i in range(1, GRID_CARS)]
    grid_paths = [arcade.u32(GRID + 48 * i + 32) for i in range(1, GRID_CARS)]
    others = field([[v + SLOWEST_POINT for v in (p[k] for k in kept[1])] for p in line_speeds[1]], shares[1], grid[:19], grid_paths[:19])
    classes = [arcade.u32(GRID + 48 * i + 44) for i in range(1, GRID_CARS)]

    def rows(values):
        return '\n'.join('    ' + ' '.join(f'{v},' for v in values[i:i + 20]) for i in range(0, len(values), 20))

    out = ['/* Written by tools/arcade_speeds.py */',
           '/* The speed at each point of National Park\'s path and Desert City\'s, 2 km/h a unit */',
           'static const u8 path_speeds[] = {']
    starts, at = [], 0
    for c in (3, 4):
        starts.append(at)
        at += counts[c]
        out += [f'    /* {LINES[c]} */', rows([min(255, round(v / 2)) for v in speeds[c]])]
    out += ['};', 'static const u16 path_start[2] = {' + ', '.join(map(str, starts)) + '};',
            '/* What each car of the grid takes of it, in 256ths */', 'static const u8 grid_speeds[] = {', rows(grid), '};',
           '/* The same for National Park and Desert City: what each has on Dinosaur Canyon with its line */', 'static const u8 other_speeds[] = {',
           rows([min(255, round(256 * v)) for v in others]), '};',
           '/* Its class: 0 the slow ones */', 'static const u8 grid_class[] = {', rows(classes), '};', '']
    line_starts, at, flat, flat_speeds = [], 0, [], []
    for c in range(3):
        line_starts.append(at)
        at += len(lines_of[c]) * len(LINES_KEPT[c])
        flat += [f'    /* {LINES[c]} */', rows([v for point in lines_of[c] for v in point])]
        flat_speeds += [f'    /* {LINES[c]} */', rows([v for point in line_speeds[c] for v in point])]
    # What a car can gain in a tick, the arcade's 0x11A68: speed wanted / its top speed x the engine's pull at the speed
    # it has, less the drag, +320. A tick of ours takes a car as far as 230.4 / 108 of the arcade's do.
    gain = f(0x286F6B8) / 2 * 230.4 * 230.4 / 108
    pull = [f(0x2872500 + 4 * v) / f(0x286F6FC) / 230.4 * gain * 2 ** 22 for v in range(2, 352, 4)]
    drag = [(f(0x286FC80 + 4 * v) + f(0x286F774)) * gain * 4096 for v in range(2, 352, 4)]
    out[-1:] = ['/* The engine at each 4 km/h: its pull, km/h a tick for each km/h the car wants, 1/2^22, and the drag, km/h a tick, 1/4096 */',
                'static const u16 engine_pull[88] = {', rows([round(v) for v in pull]), '};',
                'static const s16 engine_drag[88] = {', rows([round(v) for v in drag]), '};', '']
    out[-1:] = ['/* In the main program, src/main/tables/racing_lines.s: the arcade\'s racing lines, at every second point of the path: metres from its middle, 1/8 */',
                'extern const s8 racing_lines[] asm("main_racing_lines");',
                f'/* and their speeds there, km/h over {SLOWEST_POINT} */', f'#define SLOWEST_POINT {SLOWEST_POINT}',
                'extern const u8 line_speeds[] asm("main_line_speeds");',
                'static const u16 lines_start[3] = {' + ', '.join(map(str, line_starts)) + '};',
                '/* How many of them each course has, and which one each of the eight is */',
                'static const u8 lines_kept[3] = {' + ', '.join(str(len(LINES_KEPT[c])) for c in range(3)) + '};',
                'static const u8 line_of[3][8] = {', *['    {' + ', '.join(map(str, kept[c])) + '},' for c in range(3)], '};',
                f'/* What a car on each of the eight drives of its speeds, 1/{SHARE}: with it a lap takes as long as the arcade\'s */',
                'static const u16 path_shares[3][8] = {',
                *['    {' + ', '.join(map(str, shares[c])) + '},' for c in range(3)], '};',
                '/* Which of the eight each car of the grid has */', 'static const u8 grid_path[] = {',
                rows(grid_paths), '};', '']
    open(os.path.join(ROOT, 'src', 'race', 'ai', 'arcade_speeds.h'), 'w', newline='\n').write('\n'.join(out))

    def table(label, values):
        lines = '\n'.join(values).split('\n')
        return [f'    .global {label}', f'{label}:', *(v if '/*' in v else '    .byte ' + v.strip().rstrip(',') for v in lines)]

    out = ['/* Written by tools/arcade_speeds.py for src/race/ai/arcade_ai.c. In the main program, where there is room */',
           '/* The arcade\'s racing lines, at every second point of the path: metres from its middle, 1/8 */',
           *table('racing_lines', flat), f'/* and their speeds there, km/h over {SLOWEST_POINT} */',
           *table('line_speeds', flat_speeds), '    .balign 4', '']
    open(os.path.join(ROOT, 'src', 'main', 'tables', 'racing_lines.s'), 'w', newline='\n').write('\n'.join(out))


main()
