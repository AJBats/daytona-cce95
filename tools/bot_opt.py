"""Search the driving bot's settings, stretch by stretch, for a fast Time Attack lap (docs/bot.md,
The optimizer).

usage: bot_opt.py <bot disc cue> <course 0-4> <out dir> [--trials N] [--laps N]
  Boots the bot disc in Mednafen with the 4 MB cart, has the bot start a Time Attack race on the
  course, and once racing begins works through the course's SECTIONS stretches in the order the car
  meets them. At each stretch it saves a state, then tries settings for that stretch (struct
  stretch in src/bot/bot.h: the speed to aim for, the aim across the line, the aim further on or
  nearer): for each, the state is loaded, the settings written into the cart, and the race run
  until the car is two stretches on. A try scores the ticks it took, plus PENALTY ticks for each
  knock (the speed down KNOCK km/h or more in a tick) and each tick far off the line. The best
  stays, the race runs on to the next stretch, and so on for --laps laps (1 by default). Writes
  <out>/settings.json after each stretch and <out>/log.txt.

The race is deterministic in its ticks (docs/bot.md, Determinism), so a try scores the same every
time, and the settings found drive the same lap again from a fresh boot (tools/bot_run.py
--settings), where the race's recording can be kept as the course's ghost.
"""
import json
import math
import os
import random
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from bot_med import Mednafen  # noqa: E402
import bot_run  # noqa: E402

SECTIONS = 64
SETTINGS_AT = 0x02620000
STEP = 8                                    # frames between looks at where the car is
KNOCK, PENALTY, FAR = 12, 20, 12 * 16       # km/h a tick; ticks; 16ths of a unit off the line
BEND = 0.35                                 # radians of turn over three stretches: a corner


def settings_bytes(course, table):
    data = struct.pack('>IB3x', 0x53455431, course)
    for kmh, across, ahead in table:
        data += struct.pack('>hbb', kmh, across, ahead)
    return data


def poke_settings(m, course, table):
    data = settings_bytes(course, table)
    for k in range(0, len(data), 128):
        m.poke(SETTINGS_AT + k, data[k:k + 128])


def tail(m, n):
    """The newest n telemetry records, and the count of all so far."""
    magic, count, cap, size = struct.unpack('>4I', m.read(bot_run.TLM_AT, 16))
    if magic != 0x544C4D31:                 # the bot hasn't started yet
        return np.zeros(0, bot_run.REC), 0
    n = min(n, count)
    start = (count - n) % cap
    first = min(n, cap - start)
    raw = m.read(bot_run.TLM_AT + 16 + start * size, first * size) if first else b''
    if n > first:
        raw += m.read(bot_run.TLM_AT + 16, (n - first) * size)
    return np.frombuffer(raw, bot_run.REC), count


class Course:
    def __init__(self, n):
        self.n = n

    def section(self, idx):
        return idx * SECTIONS // self.n

    def start(self, s):
        return (s % SECTIONS) * self.n // SECTIONS


def run_to(m, crs, progress0, idx0, target, limit):
    """Run until the car's progress along the line (points from idx0, unwrapped) reaches target, or
    limit frames. Returns (ticks taken, knocks, ticks far off, reached, last progress)."""
    frames = 0
    progress, last_idx = progress0, idx0
    knocks = far = 0
    ticks = 0
    _, count0 = tail(m, 1)
    while frames < limit:
        m.frames(STEP)
        frames += STEP
        recs, count = tail(m, 64)
        new = recs[len(recs) - min(len(recs), count - count0):]
        count0 = count
        for r in new:
            if r['program'] != 4 or r['gtick'] == 0:
                continue
            ticks += 1
            d = (int(r['idx']) - last_idx) % crs.n
            if d > crs.n // 2:
                d -= crs.n
            progress += d
            last_idx = int(r['idx'])
            if abs(int(r['lat'])) > FAR:
                far += 1
        if len(new) > 1:
            k = new['kmh'].astype(int)
            knocks += int(np.sum(np.diff(k) <= -KNOCK))
        if progress >= target:
            return ticks, knocks, far, True, progress, last_idx
    return ticks, knocks, far, False, progress, last_idx


def candidates(base, corner, rng, trials):
    """The settings to try for a stretch: the current ones; then, where the line slows for a corner
    (corner: the CPU car's speed there, km/h), targets from 85% to 120% of it; then
    the aim moved across the line and further on or nearer; then random mixes to make up trials.
    (The driver goes flat out wherever it has no target: these are braking points.)"""
    seen = set()

    def once(c):
        if c not in seen:
            seen.add(c)
            return [c]
        return []

    out = once(base)
    kmh, across, ahead = base
    if corner:
        for f in (0.85, 0.9, 0.95, 1.0, 1.1, 1.2):
            out += once((min(330, int(corner * f)), across, ahead))
    for d in (-8, -4, 4, 8):
        out += once((kmh, max(-40, min(40, across + d)), ahead))
    for d in (-3, 3, 6):
        out += once((kmh, across, max(-6, min(12, ahead + d))))
    while len(out) < trials:
        out += once((rng.choice([0, 200, 230, 260, 290, 330]) if corner else kmh,
                     max(-40, min(40, across + rng.choice([-12, -6, 0, 6, 12]))),
                     max(-6, min(12, ahead + rng.choice([-3, 0, 3, 6])))))
    return out


def corner_speed(rows, crs, sec):
    """For a stretch where the line bends (the heading turns more than BEND over the stretch and the
    one after), the CPU car's slowest speed there, km/h, else 0: the speed the tries are made around."""
    n = len(rows)
    a, b, c = crs.start(sec), crs.start(sec + 1), crs.start(sec + 3)
    head = lambda i, j: math.atan2(int(rows[j % n][0]) - int(rows[i % n][0]), int(rows[j % n][1]) - int(rows[i % n][1]))
    turn = abs((head(c, c + 4) - head(a, a + 4) + math.pi) % (2 * math.pi) - math.pi)
    if turn < BEND:
        return 0
    return min(int(rows[i % n][2]) for i in range(a, max(b, a + 1)))


def main():
    cue, course, out = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    trials = int(sys.argv[sys.argv.index('--trials') + 1]) if '--trials' in sys.argv else 14
    laps = int(sys.argv[sys.argv.index('--laps') + 1]) if '--laps' in sys.argv else 1
    os.makedirs(out, exist_ok=True)
    line = os.path.join(ROOT, 'build', 'bot', 'lines', ['t7', 'dino', 'sea', 'np', 'desert'][course] + '.csv')
    rows = [r.split(',') for r in open(line).read().split()[1:]]
    crs = Course(len(rows))
    table = [(0, 0, 0)] * SECTIONS
    log = open(os.path.join(out, 'log.txt'), 'a')
    rng = random.Random(course)
    m = Mednafen(cue, out, cart=True)
    states = os.path.join(out, 'states')
    os.makedirs(states, exist_ok=True)
    try:
        data = bot_run.script_bytes(f'race:{course}:1,stop')
        m.poke(bot_run.SCRIPT_AT, data)
        poke_settings(m, course, table)
        m.frames(3000)                      # the boot in one step: pauses in it can hang it (emulator-test-recipes)
        while True:                         # until racing begins and the car is on the line
            m.frames(30)
            recs, _ = tail(m, 1)
            if len(recs) and recs[-1]['program'] == 4 and recs[-1]['gtick'] > 30:
                break
        idx = int(recs[-1]['idx'])
        progress = 0
        s = crs.section(idx) + 1
        _, _, _, _, progress, idx = run_to(m, crs, progress, idx, (crs.start(s) - idx) % crs.n, 900)
        for k in range(SECTIONS * laps):
            sec = s % SECTIONS
            state = os.path.join(states, f's{k:03d}.mcs')
            m.send(f'save_state {state}', 'save_state')
            goal = progress + (crs.start(s + 2) - crs.start(s)) % crs.n
            limit = 60 * 10
            best = None
            for cand in candidates(table[sec], corner_speed(rows, crs, sec), rng, trials):
                m.send(f'load_state {state}', 'load_state')
                trial = list(table)
                trial[sec] = cand
                poke_settings(m, course, trial)
                ticks, knocks, far, reached, _, _ = run_to(m, crs, progress, idx, goal, limit)
                score = ticks + PENALTY * knocks + far + (0 if reached else 10000)
                if best is None or score < best[0]:
                    best = (score, cand, ticks, knocks, far)
            table[sec] = best[1]
            m.send(f'load_state {state}', 'load_state')
            poke_settings(m, course, table)
            _, _, _, _, progress, idx = run_to(m, crs, progress, idx,
                                               progress + (crs.start(s + 1) - crs.start(s)) % crs.n, limit)
            msg = (f'stretch {sec:2d}: {best[1]} {best[2]} ticks over two stretches, {best[3]} knocks, '
                   f'{best[4]} ticks far off (score {best[0]})')
            print(msg, flush=True)
            log.write(msg + '\n')
            log.flush()
            json.dump({'course': course, 'table': table}, open(os.path.join(out, 'settings.json'), 'w'))
            s += 1
    finally:
        m.quit()


if __name__ == '__main__':
    main()
