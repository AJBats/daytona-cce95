"""Play the developers' recorded lap on a course (CCE's hidden replay) and print how fast it drives, to
see whether the disc's ghost files still drive a lap under the disc's handling.

usage: ghost_check.py <disc cue> <out dir> [course 0-4] [ticks]
  From boot in Mednafen: Start to the main menu, RECORDS, Down to Time Attack, Right to the courses,
  Down to the course, then START held with C: CCE's hidden playback of the developers' lap
  (SLCT leaves with 06013362 = 2, and the race start loads DAYTONA/CS<course>_GST.PAD through
  RACE.BIN 06033B2E into 0020DF00). The camera's car (0605224C) is the recording's car: each tick
  its x, z and km/h go into <out>/replay.npy, the km/h every 2 s is printed, with screenshots.

The same files are the Time Attack ghost behind the other hidden code (hold X+Y+Z and press C at
SELECT LAPS: SLCT 0602C148 loads the course's file into 0020DF00 and sets 002FC21F). They are pad
input, not positions: the race drives the car with them through a player's input path (RACE.BIN
06044344), so a lap recorded under CCE's handling doesn't drive under ours. In plain CCE, Three
Seven's runs 279-313 km/h; under ours it falls to 60-145 after the rolling start (2026-11-27).
"""
import os
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import main_syms  # noqa: E402
import menu_syms  # noqa: E402
import race_syms  # noqa: E402
from bot_med import Mednafen  # noqa: E402

PROGRAM, TITLE_STATE = main_syms.at('program_number') + 1, menu_syms.at(0x060418A2)
CAR, KMH = race_syms.var('CARS'), race_syms.var('CARS') + 0x34


def main():
    cue, out = sys.argv[1], sys.argv[2]
    course = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    ticks = int(sys.argv[4]) if len(sys.argv) > 4 else 1500
    os.makedirs(out, exist_ok=True)
    m = Mednafen(cue, out)
    try:
        m.frames(2000)
        for _ in range(40):                     # Start until the main menu is up (plain CCE's boot is longer)
            if m.read(PROGRAM, 1)[0] == 3 and m.read(TITLE_STATE, 1)[0] == 7:
                break
            m.hold('START', 6, 120)
        m.frames(120)
        for _ in range(4):                      # RECORDS
            m.hold('DOWN', 6, 40)
        m.hold('C', 6, 300)
        m.hold('DOWN', 6, 60)                   # Time Attack
        m.hold('RIGHT', 6, 60)                  # the courses
        for _ in range(course):
            m.hold('DOWN', 6, 60)
        m.shot('records')
        m.send('input START', 'input')
        m.frames(6)
        m.hold('C', 6, 6)
        m.send('input_release START', 'input_release')
        m.frames(800)
        assert m.read(main_syms.at('replay_kind'), 1)[0] == 2, 'the replay didn\'t start'
        rows = []
        for t in range(ticks):
            rows.append(struct.unpack('>3i', m.read(CAR, 12))[::2] + (struct.unpack('>i', m.read(KMH, 4))[0],))
            m.frames(2)
            if t % 150 == 0:
                m.shot(f'r{t:05d}')
    finally:
        m.quit()
    a = np.array(rows, np.int64)
    np.save(os.path.join(out, 'replay.npy'), a)
    print('km/h every 2 s:', [int(a[i:i + 60, 2].mean()) for i in range(0, len(a), 60)])


if __name__ == '__main__':
    import onprime
    onprime.run(main)
