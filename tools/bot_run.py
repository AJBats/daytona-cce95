"""Run the driving bot (make disc BOT=1, docs/bot.md) in Mednafen with the 4 MB cart, with no input
from here, and read its telemetry from the cart.

usage: bot_run.py <disc cue> <out dir> <frames> [--sound] [--step N] [--replay tlm.npy] [--delay N]
                  [--buttons buttons.npy] [--offset N] [--script STEPS] [--recording FILE]
                  [--settings settings.json]
  Boots, runs <frames> in steps of N (default 3600) with a screenshot after each, then reads the
  telemetry ring (TLM_AT in src/bot/bot.h) into <out dir>/tlm.npy and prints each race: its laps
  with their times, the place at each lap, the slowest stretches and the time spent braking.
  --sound records the sound silently to <out dir>/run.wav (Mednafen then runs at the Saturn's speed).
  --replay plays the buttons another run's telemetry recorded for each tick of its first race,
  blind, instead of driving (struct replay in src/bot/bot.h); --delay N stands N ticks on the menus
  first, so the race starts later against the console's clocks.
  --buttons plays tools/race_ml.py's buttons.npy the same way. The learner's word for its tick i
  (from 0) goes in at the bot's tick i + 2 (from 1): Mednafen's pad reaches the game a tick later
  than the bot's raw data, since a pad held over a tick is in the SMPC data the next tick's refresh
  reads. The bot's first tick gets the gas. --offset N shifts that (default -1; each 1 lower is a
  tick later). Checked on a whole Arcade race: every tick the same. --launch L holds the gas
  before GO only from the countdown's L (race_ml.py --launch; 0, the default, holds it throughout).
  --script replaces the bot's script, e.g. race:4:1,stop (Desert City in Time Attack, then stand):
  steps race:<course>:<type 0 Arcade, 1 Time Attack>, wait:<frames>, mode:<game mode>, stop.
  --recording saves the race's replay recording (12,288 bytes at 00200000) at the end: after a
  Time Attack race, a ghost for tools/ghost_put.py.
  --settings gives the driver the stretch settings tools/bot_opt.py found.
"""
import os
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from bot_med import Mednafen  # noqa: E402
import main_syms  # noqa: E402

TLM_AT = 0x02700000
REC = np.dtype([('frame', '>u4'), ('program', 'u1'), ('race', 'u1'), ('place', 'u1'), ('lap', 'u1'),
                ('x', '>i4'), ('z', '>i4'), ('kmh', '>u2'), ('idx', '>u2'), ('buttons', '>u2'), ('err', '>i2'),
                ('track', 'u1'), ('looped', 'u1'), ('step', 'u1'), ('note', 'u1'), ('target', '>u2'),
                ('lat', '>i2'), ('drones', '>u4'), ('rtick', '>u4'), ('yaw', '>u2'), ('spare', '>u2'),
                ('gtick', '>u4')])
REPLAY_AT = 0x02600000
SCRIPT_AT = 0x02610000
OPS = {'race': 0, 'wait': 1, 'mode': 2, 'stop': 3}


def script_bytes(text):
    data = struct.pack('>I', 0x53435231)
    for step in text.split(','):
        op, *args = step.split(':')
        if op == 'race':
            data += struct.pack('>BBBxH', OPS[op], int(args[0]), int(args[1]), 0)
        elif op == 'wait':
            data += struct.pack('>BBBxH', OPS[op], 0, 0, int(args[0]))
        elif op == 'mode':
            data += struct.pack('>BBBxH', OPS[op], int(args[0]), 0, 0)
        else:
            data += struct.pack('>BBBxH', OPS[op], 0, 0, 0)
    return data


def read_tlm(m):
    magic, count, cap, size = struct.unpack('>4I', m.read(TLM_AT, 16))
    if magic != 0x544C4D31:
        sys.exit(f'no telemetry at {TLM_AT:08X} (magic {magic:08X}): no cart, or the bot never ran')
    assert size == REC.itemsize, (size, REC.itemsize)
    n = min(count, cap)
    raw = b''
    first = count - n
    # read in 1 MB pieces, oldest first
    start = first % cap
    for lo, hi in ((start, min(cap, start + n)), (0, max(0, start + n - cap))):
        if hi > lo:
            raw += m.read(TLM_AT + 16 + lo * size, (hi - lo) * size)
    return np.frombuffer(raw, REC)


def report(t):
    race = t[t['program'] == 4]
    if not len(race):
        print('no race in the telemetry')
        return
    print(f'{len(t)} records, frames {t["frame"][0]}-{t["frame"][-1]}; {len(race)} in races')
    laps = race['lap'].astype(int)
    for lap in sorted(set(laps)):
        r = race[laps == lap]
        moving = r[r['race'] == 1]
        if not len(moving):
            continue
        secs = (moving["frame"][-1] - moving["frame"][0]) / 30     # the bot ticks with the pad read, 30 a second
        brake = np.mean((moving['buttons'] & 0x0200) != 0) * 100
        print(f'  lap {lap}: {secs:6.2f} s, place {moving["place"][0]} -> {moving["place"][-1]}, '
              f'{moving["kmh"].min()}-{moving["kmh"].max()} km/h (mean {moving["kmh"].mean():.0f}), '
              f'braking {brake:.0f}% of frames, |err| mean {np.abs(moving["err"]).mean():.0f}')


def main():
    cue, out, frames = sys.argv[1], sys.argv[2], int(sys.argv[3])
    step = int(sys.argv[sys.argv.index('--step') + 1]) if '--step' in sys.argv else 3600
    os.makedirs(out, exist_ok=True)
    m = Mednafen(cue, out, cart=True, sound_to=os.path.join(out, 'run.wav') if '--sound' in sys.argv else None)
    try:
        print('cart id', m.read(0x24FFFFFF, 1).hex(), flush=True)
        if '--settings' in sys.argv:
            import json
            import bot_opt
            st = json.load(open(sys.argv[sys.argv.index('--settings') + 1]))
            bot_opt.poke_settings(m, st['course'], [tuple(x) for x in st['table']])
        if '--script' in sys.argv:
            data = script_bytes(sys.argv[sys.argv.index('--script') + 1])
            for k in range(0, len(data), 128):
                m.poke(SCRIPT_AT + k, data[k:k + 128])
        buttons = None
        if '--replay' in sys.argv:
            src = np.load(sys.argv[sys.argv.index('--replay') + 1])
            race = src[src['program'] == 4]
            race = race[:np.argmax(np.diff(race['rtick'].astype(np.int64)) < 0) or len(race)]   # the first race
            race = race[race['gtick'] > 0]
            buttons = np.zeros(int(race['gtick'].max()) + 1, '>u2')
            buttons[race['gtick'].astype(int)] = race['buttons']
        if '--buttons' in sys.argv:         # tools/race_ml.py's: a word a tick from its first tick of racing
            import fastmed
            src = np.load(sys.argv[sys.argv.index('--buttons') + 1])
            offset = int(sys.argv[sys.argv.index('--offset') + 1]) if '--offset' in sys.argv else -1
            buttons = np.zeros(len(src) + 2, '>u2')
            for k in range(1, len(buttons)):
                if k - 1 + offset < 0:
                    buttons[k] = 0x0100     # the gas, held into racing as tools/race_ml.py's to_race does
                elif k - 1 + offset < len(src):
                    buttons[k] = fastmed.to_game(int(src[k - 1 + offset]))
        if buttons is not None:
            delay = int(sys.argv[sys.argv.index('--delay') + 1]) if '--delay' in sys.argv else 0
            launch = int(sys.argv[sys.argv.index('--launch') + 1]) if '--launch' in sys.argv else 0
            data = struct.pack('>4I', 0x52504C31, len(buttons), delay, launch) + buttons.tobytes()
            for k in range(0, len(data), 128):
                m.poke(REPLAY_AT + k, data[k:k + 128])
            print(f'replay: {len(buttons)} ticks, {delay} ticks late', flush=True)
        done = 0
        while done < frames:
            n = min(step, frames - done)
            m.frames(n)
            done += n
            m.shot(f'f{done:06d}')
            p = m.read(main_syms.at('program_number') + 1, 1)[0]
            print(f'{done}: program {p}', flush=True)
        t = read_tlm(m)
        if '--recording' in sys.argv:
            open(sys.argv[sys.argv.index('--recording') + 1], 'wb').write(m.read(0x00200000, 12288))
    finally:
        m.quit()
    np.save(os.path.join(out, 'tlm.npy'), t)
    report(t)


if __name__ == '__main__':
    import onprime
    onprime.run(main)
