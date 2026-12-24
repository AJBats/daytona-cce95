"""Play a race recording through CCE's hidden replay and log the car's state every tick: what a lap
does, corner by corner (a player's lap to learn from, or the bot's).

usage: ghost_trace.py <disc dir> <course 0-4> <recording.bin> <out dir> [ticks]
  Puts the recording on a copy of the disc as the course's developer ghost (tools/ghost_put.py),
  plays it from RECORDS (Time Attack, the course, START held with C; tools/ghost_check.py), and
  writes <out>/trace.npz: for each tick of the replay, the player's car block (0x200 bytes at
  0605224C) and its laps. Useful fields of the block (docs/findings.md, docs/conformance.md): x, z
  +0, +8; yaw +0xE (the heading is minus it); speed +0x24; km/h +0x34; slip angle +0x68;
  steering +0x78; throttle +0x80; brake +0x90; rpm +0xD0; gear +0x17A (word).
"""
import os
import struct
import subprocess
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import main_syms  # noqa: E402
import menu_syms  # noqa: E402
import race_syms  # noqa: E402
from bot_med import Mednafen  # noqa: E402

PROGRAM, TITLE_STATE = main_syms.at('program_number') + 1, menu_syms.at(0x060418A2)
CAR, PLAYER_REC = race_syms.var('CARS'), race_syms.var('PLAYER_RECORD')


def main():
    disc, course, rec, out = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4]
    ticks = int(sys.argv[5]) if len(sys.argv) > 5 else 5500
    os.makedirs(out, exist_ok=True)
    copy = os.path.join(out, 'disc')
    subprocess.run([sys.executable, '-I', os.path.join(ROOT, 'tools', 'ghost_put.py'), disc, copy, str(course), rec],
                   check=True)
    cue = os.path.join(copy, [f for f in os.listdir(copy) if f.endswith('.cue')][0])
    m = Mednafen(cue, out)
    blocks, laps = [], []
    try:
        m.frames(2000)
        for _ in range(40):
            if m.read(PROGRAM, 1)[0] == 3 and m.read(TITLE_STATE, 1)[0] == 7:
                break
            m.hold('START', 6, 120)
        m.frames(120)
        for _ in range(4):
            m.hold('DOWN', 6, 40)
        m.hold('C', 6, 300)
        m.hold('DOWN', 6, 60)
        m.hold('RIGHT', 6, 60)
        for _ in range(course):
            m.hold('DOWN', 6, 60)
        m.send('input START', 'input')
        m.frames(6)
        m.hold('C', 6, 6)
        m.send('input_release START', 'input_release')
        m.frames(400)
        assert m.read(main_syms.at('replay_kind'), 1)[0] == 2, 'the replay didn\'t start'
        for t in range(ticks):
            blocks.append(np.frombuffer(m.read(CAR, 0x200), 'u1'))
            rec_at = struct.unpack('>I', m.read(PLAYER_REC, 4))[0]
            laps.append(struct.unpack('>H', m.read(rec_at + 8, 2))[0] if rec_at else 0)
            m.frames(2)
            if t % 300 == 0:
                m.shot(f't{t:05d}')
            if m.read(PROGRAM, 1)[0] != 4:
                break
    finally:
        m.quit()
    np.savez(os.path.join(out, 'trace.npz'), block=np.array(blocks), lap=np.array(laps))
    print(f'{len(blocks)} ticks traced, laps {min(laps)}-{max(laps)}')


if __name__ == '__main__':
    main()
