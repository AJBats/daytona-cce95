#!/usr/bin/env python3
"""95's dance of the GAME OVER letters, as tables for src/race/hud/game_over_letters.c.

usage: game_over_letters.py record TIME.bin FINISH.bin   95 in Mednafen: its RESULTS state started from the attract, and the
                                              letters' memory kept for 900 frames; as when time runs out, and as when
                                              the race is done
       game_over_letters.py table TIME.bin FINISH.bin    writes src/race/hud/game_over_letters_data.h, and checks that
                                              the tables give back every corner recorded

95 moves the letters 20 times a second. Letter n comes 10n ticks after the first: from its place at the edge as a point,
far too large, then down to 32 by 24 dots (IN). From tick 77 + 5n it turns a little in 4 ticks, each letter to an angle of its own
(TURN). From tick 118 all of them spin round their upright middle together, twice (118 and 119: SPIN_FIRST, a shape a letter; then
SPIN, one shape for all), and rest from tick 150. At 165 they are gone.

When the race is done 95 has another dance (bit 0 of 0607EBF4, 06016D04 and 06017452). The letters come at the same ticks, but from
the other side and as in a mirror, each to the place across (FLY_ACROSS, ARRIVE). From tick 77 + 5n letter n turns the right way round
and crosses to its own place (CROSS). From tick 116 they spin in groups and change places (ROUND: a letter's way from its own
place, ROUND_SETS and ROUND_SHAPES its shape), and rest from tick 151. Corners are x, y from the letter's
middle, in the order VDP1 takes them. docs/game_over.md has the addresses in 95.
"""
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'src', 'race', 'hud', 'game_over_letters_data.h')
AT, SIZE, FRAMES = 0x06084FC8, 0x700, 900
CORNERS = 0x4C8                     # 06085490: 24 bytes a letter, the corners from +8
TICK = 3                            # frames
IN_STEPS, FLY = 15, 3
TURN_AT, TURN_EACH, TURN_STEPS = 77, 5, 4
SPIN_AT, FIRST, REST_AT, GONE_AT = 118, 2, 150, 165
CROSS, ROUND_AT, ROUND_REST = 9, 116, 151


def record(path, finish):
    sys.path.insert(0, os.path.join(ROOT, 'tools'))
    os.environ.setdefault('BOT_MDFN_ARGS', '-ss.cart auto')
    import soundlab
    from bot_med import Mednafen
    path = os.path.abspath(path).replace('\\', '/')
    m = Mednafen(soundlab.CUES['dusa'], os.path.dirname(path))
    m.send('run_to_frame 2000', 'done run_to_frame', 900)
    if finish:
        m.poke(0x0607EBF4, struct.pack('>I', 1))
    m.poke(0x0605AD10, struct.pack('>I', 24))
    m.send(f'mem_sample {AT:08X} {SIZE:X} {FRAMES} {path}', 'done mem_sample', 900)
    m.quit()


def ticks(path):
    """The corners of the eight letters, for each tick."""
    d = open(path, 'rb').read()

    def corners(frame, n):
        return struct.unpack_from('>8h', d, frame * SIZE + CORNERS + 24 * n + 8)

    first = next(f for f in range(1, len(d) // SIZE) if corners(f, 0) != corners(f - 1, 0) and any(corners(f, 0)))
    return [[corners(first + TICK * k + 1, n) for n in range(8)] for k in range(GONE_AT + 1)]


def check(ours, tick):
    wrong = [(k, n, ours(k, n), tick[k][n]) for k in range(GONE_AT) for n in range(8) if ours(k, n) != tick[k][n]]
    if wrong:
        sys.exit(f'{len(wrong)} of the letters come out wrong, the first (tick, letter, ours, 95): {wrong[0]}')


def row(v):
    return '{' + ', '.join(map(str, v)) + '}'


def rows(v):
    return ',\n'.join('    ' + row(r) for r in v)


def across(tick, size):
    """The tables of the dance when the race is done. size: how a letter comes, the same in both."""
    def middle(c):
        return (c[0] + c[4]) // 2

    fly = [[middle(tick[10 * n + s][n]) for s in range(FLY)] for n in range(8)]
    arrive = [tick[10 * n + IN_STEPS][n][0] - size[IN_STEPS][2] for n in range(8)]
    home = [middle(tick[ROUND_REST][n]) for n in range(8)]
    cross = [[middle(tick[min(TURN_AT + TURN_EACH * n + s, ROUND_AT - 1)][n]) for s in range(CROSS)] for n in range(8)]
    upright = tick[ROUND_REST][0]
    upright = tuple(v - (0 if i & 1 else middle(upright)) for i, v in enumerate(upright))
    shapes, sets, ways, which = [upright], [], [], []

    def at(v, table):
        if v not in table:
            table.append(v)
        return table.index(v)

    for k in range(ROUND_AT, ROUND_REST + 1):
        c = tick[k]
        shape = tuple(at(tuple(v - (0 if i & 1 else middle(c[n])) for i, v in enumerate(c[n])), shapes) for n in range(8))
        which.append(at((at(shape, sets),) + tuple(middle(c[n]) - home[n] for n in range(8)), ways))

    def ours(k, n):
        t, over = k - 10 * n, k - TURN_AT - TURN_EACH * n
        if k >= ROUND_AT:
            way = ways[which[min(k, ROUND_REST) - ROUND_AT]]
            x, c = home[n] + way[1 + n], shapes[sets[way[0]][n]]
        elif over >= 0:
            x, c = cross[n][min(over, CROSS - 1)], upright
        elif t < 0:
            return (0,) * 8
        else:
            left, top, right, bottom = size[min(t, IN_STEPS)]
            x, c = fly[n][t] if t < FLY else arrive[n], (right, top, left, top, left, bottom, right, bottom)
        return tuple(v + (0 if i & 1 else x) for i, v in enumerate(c))

    check(ours, tick)
    return f'''
/* The dance when the race is done */
#define CROSS_STEPS {CROSS}
#define ROUND_AT {ROUND_AT}
#define ROUND_REST_AT {ROUND_REST}

static const s16 FLY_ACROSS[8][FLY_STEPS] = {{
{rows(fly)}
}};
static const s16 ARRIVE[8] = {row(arrive)};
static const s16 HOME[8] = {row(home)};
static const s16 CROSS[8][CROSS_STEPS] = {{
{rows(cross)}
}};
/* The first: upright, at rest */
static const s8 ROUND_SHAPES[{len(shapes)}][8] = {{
{rows(shapes)}
}};
static const u8 ROUND_SETS[{len(sets)}][8] = {{
{rows(sets)}
}};
/* Which set, then the eight letters' way from their places */
static const s8 ROUND[{len(ways)}][9] = {{
{rows(ways)}
}};
/* Which of them, by tick */
static const u8 ROUND_TICKS[ROUND_REST_AT + 1 - ROUND_AT] = {{
    {', '.join(map(str, which))}
}};
'''


def table(path, finish):
    tick = ticks(path)
    middle = [(c[0] + c[4]) // 2 for c in tick[REST_AT]]

    def shape(k, n):
        return tuple(v - (0 if i & 1 else middle[n]) for i, v in enumerate(tick[k][n]))

    fly = [[(tick[10 * n + s][n][0] + tick[10 * n + s][n][2]) // 2 for s in range(FLY)] for n in range(8)]
    size = []
    for s in range(IN_STEPS + 1):
        c = tick[10 * 0 + s][0]
        x = fly[0][s] if s < FLY else middle[0]
        size.append((c[0] - x, c[1], c[4] - x, c[5]))
    turn = [[shape(TURN_AT + TURN_EACH * n + s, n) for s in range(TURN_STEPS)] for n in range(8)]
    spin_first = [[shape(SPIN_AT + s, n) for n in range(8)] for s in range(FIRST)]
    spins, spin_ticks = [], []
    for k in range(SPIN_AT + FIRST, REST_AT + 1):
        s = shape(k, 0)
        if not spins or spins[-1] != s:
            spins.append(s)
        spin_ticks.append(len(spins) - 1)

    def ours(k, n):
        """What game_over_letters.c makes of the tables."""
        t = k - 10 * n
        if k >= SPIN_AT + FIRST:
            c = spins[spin_ticks[min(k, REST_AT) - SPIN_AT - FIRST]]
        elif k >= SPIN_AT:
            c = spin_first[k - SPIN_AT][n]
        elif k >= TURN_AT + TURN_EACH * n:
            c = turn[n][min(k - TURN_AT - TURN_EACH * n, TURN_STEPS - 1)]
        elif t < 0:
            return (0,) * 8
        else:
            left, top, right, bottom = size[min(t, IN_STEPS)]
            c = (left, top, right, top, right, bottom, left, bottom)
            if t < FLY:
                return tuple(v + (0 if i & 1 else fly[n][t]) for i, v in enumerate(c))
        return tuple(v + (0 if i & 1 else middle[n]) for i, v in enumerate(c))

    check(ours, tick)

    text = f'''/* Written by tools/game_over_letters.py from 95 as it runs; what each table is, is told there. */
#define IN_STEPS {IN_STEPS}
#define FLY_STEPS {FLY}
#define TURN_AT {TURN_AT}
#define TURN_EACH {TURN_EACH}
#define TURN_STEPS {TURN_STEPS}
#define SPIN_AT {SPIN_AT}
#define SPIN_FIRST_STEPS {FIRST}
#define REST_AT {REST_AT}

static const s16 MIDDLE[8] = {row(middle)};
static const s16 FLY[8][FLY_STEPS] = {{
{rows(fly)}
}};
/* left, top, right, bottom */
static const s8 IN[IN_STEPS + 1][4] = {{
{rows(size)}
}};
static const s8 TURN[8][TURN_STEPS][8] = {{
''' + ',\n'.join('    {' + ',\n     '.join(row(s) for s in t) + '}' for t in turn) + f'''
}};
static const s8 SPIN_FIRST[SPIN_FIRST_STEPS][8][8] = {{
''' + ',\n'.join('    {' + ',\n     '.join(row(s) for s in t) + '}' for t in spin_first) + f'''
}};
static const s8 SPIN[{len(spins)}][8] = {{
{rows(spins)}
}};
/* Which of them, by tick */
static const u8 SPIN_TICKS[REST_AT + 1 - SPIN_AT - SPIN_FIRST_STEPS] = {{
    {', '.join(map(str, spin_ticks))}
}};
''' + across(ticks(finish), size)
    with open(OUT, 'w', newline='\n') as f:
        f.write(text)
    print(f'{OUT}: every corner of {GONE_AT} ticks as recorded')


if __name__ == '__main__':
    if len(sys.argv) != 4 or sys.argv[1] not in ('record', 'table'):
        sys.exit(__doc__)
    if sys.argv[1] == 'record':
        record(sys.argv[2], False)
        record(sys.argv[3], True)
    else:
        table(*sys.argv[2:])
