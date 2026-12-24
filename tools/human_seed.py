"""A player's race, from the race's own recording, as a seed for the learner (tools/race_ml.py --seed):
the player's buttons at each point of their fastest lap, which the learner's driver then presses at
the same point, and the search improves on (docs/bot.md, Seeded from a player's lap).

usage: human_seed.py <disc cue> <course 0-4> <recording.bin> <player's home> <out dir> [--again]
                     [--seed-only]

The recording is the 12,288 bytes at 00200000 taken after the player's Time Attack race (docs/bot.md,
Ghosts). The player's home is a Mednafen home holding their save: the recording is pad buttons,
which the race maps through the save's KEY CONFIG.

1. Put the recording on a copy of the disc as the course's developer ghost (tools/ghost_put.py) and
   play it as the developers' replay on a fast link with the player's home (replay): the player's
   own race again. Each tick, the car and the pad word the replay fed the race (060540F4), checked
   against the recording's own stream (decode). <out>/player.npz.
2. Drive the race again on a fresh home from the learner's kind of start (race_ml.to_race, launched
   as the player launched), the player's buttons put in the learner's layout
   (TYPE A: B the gas, C the brake, R and L up and down a gear), an H gate's gear picks made as
   shifts (check): how near the learner's layout comes to the player's race. <out>/type_a.npz.
3. Write <out>/<course>_seed.csv (write_seed): the player's fastest flying lap a point a tick, its
   position and speed (the racing line's columns), then the buttons in TYPE A that the learner's
   driver presses with the car there, the gear picked, and the car's yaw.

--again starts from the last run's player.npz, and --seed-only writes the seed and stops.

Mednafen's pad reaches the race a tick late: the buttons pressed with the car as it is after tick
t are the race's input on tick t + 2 (LAG).
"""
import csv
import os
import struct
import subprocess
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import bot_med  # noqa: E402
import main_syms  # noqa: E402
import race_syms  # noqa: E402
from fastmed import Link, C, DOWN, LEFT, RIGHT, START  # noqa: E402
from race_ml import (CAR, COURSES, GAS, BRAKE, H_GATE, KEY_CONFIG, PLAYER_REC, PROGRAM, RACE_STATE,  # noqa: E402
                     RACING, SHIFT_DOWN, SHIFT_UP, TICK, TICK_WIDTH, TITLE_STATE, to_race)

PAD = race_syms.var('PAD_COPIES')           # the pad word the race reads (a replay's, in a replay)
REPLAYING = main_syms.at('replay_kind')                      # 2: the race is the developers' replay
LAG = 2
SHIFT_GAP = 2                               # ticks between the shifts of a two-gear pick (a shift shows
                                            # in the car a tick after it's pressed)


def decode(rec):
    """The recording's pad stream (from +20, +4 bytes long) as a game pad word a tick. An entry is
    a tag byte (bit 7 clear) whose bits say which bytes of the tick's input change, one byte
    following for each set bit in order from bit 0 (bit 4: the word's high byte, A B C START and
    the d-pad; bit 5: its low byte, R X Y Z L); then, if the input holds for more ticks, count bytes
    (bit 7 set): the entry lasts 2 ticks plus the sum of their low 7 bits, each 0xFF counting 128."""
    n = struct.unpack_from('>I', rec, 4)[0]
    s = rec[20:20 + n]
    words, hi, lo, i = [], 0, 0, 0
    while i < len(s):
        tag = s[i]
        i += 1
        if tag & 0x80:
            raise ValueError(f'stream byte {i - 1}: a count with no entry')
        for bit in range(7):
            if tag & (1 << bit):
                if bit == 4:
                    hi = s[i]
                elif bit == 5:
                    lo = s[i]
                i += 1
        run = 1
        if i < len(s) and s[i] & 0x80:
            run = 2
            while i < len(s) and s[i] & 0x80:
                run += (s[i] & 0x7F) + (s[i] == 0xFF)
                i += 1
        words += [hi << 8 | lo] * run
    return words


class KeyConfig:
    """A player's KEY CONFIG as the race holds it (P1 at 0605273C): game pad word masks."""

    def __init__(self, raw):
        w = struct.unpack('>20H', raw[:0x28])
        self.up, self.down, self.gas, self.brake = w[10], w[11], w[12], w[13]
        self.gears = list(w[14:18])         # gears 1-4, with no shift-down button (an H gate)
        self.right, self.left = w[18], w[19]
        self.h_gate = self.down == 0

    def __str__(self):
        return (f'gas {self.gas:04X} brake {self.brake:04X} right {self.right:04X} left {self.left:04X} ' +
                (f'H gate {" ".join(f"{m:04X}" for m in self.gears)}' if self.h_gate else
                 f'up {self.up:04X} down {self.down:04X}'))


def link(cue, out, home):
    """A fast link, with that Mednafen home and its save as the backup cart (None: the learner's)."""
    bot_med.HOME = home or os.environ.get('BOT_HOME') or os.path.join(ROOT, 'build', 'mednafen_bot_home')
    os.environ['BOT_MDFN_ARGS'] = '-nothrottle 1' + (' -ss.cart backup' if home else '')
    return Link(cue, out)


def replay(cue, course, out, home):
    """The developers' replay of the course (RECORDS, Time Attack, the course, START held with C;
    tools/ghost_check.py), logged from its start to its end: on each tick the race state, the pad
    word, the car's block and its laps. With it, the KEY CONFIG at the first tick of racing."""
    k = link(cue, os.path.join(out, 'replay_link'), home)
    log = {'race': [], 'pad': [], 'block': [], 'lap': []}
    key_config = None
    try:
        k.frames(2000)
        for _ in range(40):
            if k.u8(PROGRAM) == 3 and k.u8(TITLE_STATE) == 7:
                break
            k.frames(6, START)
            k.frames(120)
        k.frames(120)
        for b, n, gap in [(DOWN, 4, 40), (C, 1, 300), (DOWN, 1, 60), (RIGHT, 1, 60), (DOWN, course, 60)]:
            for _ in range(n):
                k.frames(6, b)
                k.frames(gap)
        k.frames(6, START)
        k.frames(6, START | C)
        k.frames(6, START)
        for _ in range(600):
            if k.u8(REPLAYING) == 2:
                break
            k.tick(0, TICK, TICK_WIDTH, 8, [])
        else:
            sys.exit('the replay didn\'t start')
        for _ in range(30000):
            _, (race, pad, block) = k.tick(0, TICK, TICK_WIDTH, 8, [(RACE_STATE, 1), (PAD, 2), (CAR, 0x200)])
            at = struct.unpack('>I', k.read(PLAYER_REC, 4))[0]
            log['race'].append(race[0])
            log['pad'].append(struct.unpack('>H', pad)[0])
            log['block'].append(np.frombuffer(block, 'u1'))
            log['lap'].append(struct.unpack('>H', k.read(at + 8, 2))[0] if at else 0)
            if race[0] == RACING and key_config is None:
                key_config = np.frombuffer(k.read(KEY_CONFIG, 0x28), 'u1')
            if key_config is not None and race[0] != RACING:
                break
    finally:
        k.quit()
    log = {key: np.array(v) for key, v in log.items()}
    log['key_config'] = key_config
    return log


def fields(block):
    """The car's fields from its blocks (rows of 0x200 bytes)."""
    f32 = lambda o: block[:, o:o + 4].copy().view('>i4').ravel()
    return {'x': f32(0) / 65536, 'z': f32(8) / 65536, 'yaw': block[:, 0x0E:0x10].copy().view('>u2').ravel(),
            'kmh': f32(0x34), 'slip': f32(0x68), 'steer': f32(0x78), 'rpm': f32(0xD0),
            'gear': block[:, 0x17A:0x17C].copy().view('>i2').ravel()}


def laps_of(race):
    """[(lap, first tick, ticks)] of the race's full laps."""
    lap = race['lap']
    starts = [0] + [i for i in range(1, len(lap)) if lap[i] != lap[i - 1]]
    return [(int(lap[a]), a, c - a) for a, c in zip(starts, starts[1:])]


def player_picks(words, cfg):
    """The gear the player has picked by each tick (0-3), or None for none yet: an H gate picks a
    gear on the tick its button goes down; a sequential gearbox's shifts are followed from 1st."""
    picks, gear, prev = [], None, 0
    for w in words:
        if cfg.h_gate:
            for g, m in enumerate(cfg.gears):
                if m and w & m and not prev & m:
                    gear = g
        else:
            if cfg.up and w & cfg.up and not prev & cfg.up:
                gear = min(3, (gear or 0) + 1)
            if cfg.down and w & cfg.down and not prev & cfg.down:
                gear = max(0, (gear or 0) - 1)
        picks.append(gear)
        prev = w
    return picks


def type_a(w, cfg):
    """A game pad word under the player's KEY CONFIG as the learner's buttons (link bits), pedals and
    steering only."""
    b = 0
    if w & cfg.gas:
        b |= GAS
    if w & cfg.brake:
        b |= BRAKE
    if w & cfg.left:
        b |= LEFT
    if w & cfg.right:
        b |= RIGHT
    return b


def check(cue, course, gearbox, player, cfg, out):
    """The player's race driven from the learner's start in TYPE A, tick for tick (see above); with an
    H gate in the player's KEY CONFIG, the learner's own (race_ml.H_GATE)."""
    if gearbox == 'mt' and cfg.h_gate:
        gearbox = 'h'
    words =[int(w) for w in player['pad']]
    go = int(np.argmax(player['race'] == RACING))
    first_gas = max(t for t in range(go) if not words[t] & cfg.gas) + 1
    braked = all(words[t] & cfg.brake for t in range(first_gas, go + 1))
    launch = f'{go - first_gas + 1}{"b" if braked else ""}'   # (race_ml.parse_launch)
    picks = player_picks(words, cfg)
    k = link(cue, os.path.join(out, 'type_a_link'), None)
    log = {'block': [], 'lap': [], 'race': [], 'buttons': []}
    try:
        to_race(k, course, gearbox, 'ta', launch=launch)
        laps_at = struct.unpack('>I', k.read(PLAYER_REC, 4))[0] + 8
        car, since = None, 99
        for t in range(go + LAG, len(words)):
            b = type_a(words[t], cfg)
            since += 1
            if car is not None and picks[t] is not None and since >= SHIFT_GAP:
                gear = struct.unpack_from('>h', car, 0x17A)[0]
                if gear != picks[t]:
                    b |= H_GATE[picks[t]] if gearbox == 'h' else SHIFT_UP if gear < picks[t] else SHIFT_DOWN
                    since = 0
            _, (car, race) = k.tick(b, TICK, TICK_WIDTH, 8, [(CAR, 0x200), (RACE_STATE, 1)])
            log['block'].append(np.frombuffer(car, 'u1'))
            log['lap'].append(struct.unpack('>H', k.read(laps_at, 2))[0])
            log['race'].append(race[0])
            log['buttons'].append(b)
            if race[0] != RACING:
                break
    finally:
        k.quit()
    print(f'In the learner\'s layout from its start, gearbox {gearbox}, launch {launch}: ' +
          ', '.join(f'lap {n} {c / 30:.2f} s' for n, _, c in laps_of(log)))
    return {key: np.array(v) for key, v in log.items()}


def write_seed(player, cfg, path):
    """The player's fastest flying lap as a seed, a point a tick: where the car was after the tick,
    and the buttons the race took LAG ticks on (which the learner's driver, seeing the car there,
    presses). The gear is the one picked by then."""
    words = [int(w) for w in player['pad']]
    picks = player_picks(words, cfg)
    p = fields(player['block'])
    flying = [lp for lp in laps_of(player) if lp[0] >= 1]
    lap, a, c = min(flying, key=lambda lp: lp[2])
    with open(path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(['x', 'z', 'kmh', 'buttons', 'gear', 'yaw'])
        for i in range(a, a + c):
            t = min(i + LAG, len(words) - 1)
            gear = picks[t] if picks[t] is not None else int(p['gear'][i])
            w.writerow([int(round(p['x'][i] * 65536)), int(round(p['z'][i] * 65536)), int(p['kmh'][i]),
                        type_a(words[t], cfg), gear, int(p['yaw'][i])])
    print(f'seed: lap {lap}, {c / 30:.2f} s, {c} points -> {path}')


def main():
    cue, course, rec_path, home, out = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4], sys.argv[5]
    os.makedirs(out, exist_ok=True)
    rec = open(rec_path, 'rb').read()
    seed_path = os.path.join(out, f'{COURSES[course]}_seed.csv')
    gearbox = 'mt' if rec[11] else 'at'
    words = decode(rec)
    print(f'{rec_path}: {len(words)} ticks of buttons, {gearbox}', flush=True)

    # 1. the player's race, as the developers' replay (--again: the last run's)
    if '--again' in sys.argv:
        player = dict(np.load(os.path.join(out, 'player.npz')))
    else:
        disc = os.path.join(out, 'disc')
        subprocess.run([sys.executable, '-I', os.path.join(ROOT, 'tools', 'ghost_put.py'), os.path.dirname(cue),
                        disc, str(course), rec_path], check=True)
        player = replay(os.path.join(disc, os.path.basename(cue)), course, out, home)
        np.savez(os.path.join(out, 'player.npz'), **player)
    cfg = KeyConfig(player['key_config'].tobytes())
    if '--seed-only' in sys.argv:
        write_seed(player, cfg, seed_path)
        return
    pad = [int(w) for w in player['pad']]
    at = next((o for o in range(len(pad)) if pad[o:o + len(words)] == words[:len(pad) - o]), None)
    if at is None:
        sys.exit('the replay did not feed the race the recording\'s buttons')
    go = int(np.argmax(player['race'] == RACING))
    print(f'the player\'s KEY CONFIG: {cfg}')
    print('the player\'s race: ' + ', '.join(f'lap {n} {c / 30:.2f} s' for n, _, c in laps_of(player)) +
          f'; the recording\'s tick {go - at} is the first of racing', flush=True)

    # 2. the same from the learner's start, in TYPE A
    mine = check(cue, course, gearbox, player, cfg, out)
    np.savez(os.path.join(out, 'type_a.npz'), **mine)
    p, m = fields(player['block'][go + LAG - 1:]), fields(mine['block'])
    n = min(len(p['x']), len(m['x']))
    apart = np.hypot(p['x'][:n] - m['x'][:n], p['z'][:n] - m['z'][:n])
    off = np.nonzero(apart > 0.5)[0]
    print(f'Against the player: within half a unit to tick {off[0] if len(off) else n} of {n}; '
          f'{apart[:600].max():.1f} units apart at most in the first 20 s', flush=True)

    # 3. the seed
    write_seed(player, cfg, seed_path)


if __name__ == '__main__':
    main()
