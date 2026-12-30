"""Whether the game finds every file of its disc, and every program still loads (DISC_DIRECTORY, src/shared.s).

usage: files_test.py fill FILES       make disc FULL=1's step: empty files, listed first, until the table of the disc's directory is
                                      full to its last entry. Files of our own that aren't on CCE's disc then come after them, past
                                      the 256 that CCE's table held
       files_test.py walk CUE [NAME]  from boot in Mednafen through every program: the attract, the menu, its pages, a race on
                                      each course and all that can follow one. After each, the table in RAM has to be the disc's directory, entry
                                      by entry, and the main loop has to go on. Pictures in build/scratch/files_test/NAME
"""
import argparse
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cdimage  # noqa: E402
import mkdisc  # noqa: E402
import shared_syms  # noqa: E402

TABLE = shared_syms.names()['DISC_DIRECTORY']
PROGRAMS = {1: 'backup', 2: 'attract', 3: 'menu', 4: 'race', 5: 'name', 6: 'result2p', 7: 'ending'}
# How a race ends (what the program returns): the program that next_program then takes.
ENDS = ((1, 5), (2, 6), (3, 3), (4, 7), (5, 1))


def fill(files):
    listing = os.path.join(files, 'PATCHED.txt')
    have = [n for n in open(listing).read().split() if not n.startswith('DAYTONA/ZZ')]
    on_disc = {'DAYTONA/' + n for n in os.listdir(os.path.join(ROOT, 'extracted', 'cce', 'DAYTONA'))}
    total = 2 + len(on_disc | {n for n in have if n.startswith('DAYTONA/')})
    more = [f'DAYTONA/ZZ{k:03d}.BIN' for k in range(mkdisc.DIRECTORY_HOLDS - total)]
    for n in more:
        open(os.path.join(files, n), 'wb').write(n.encode().ljust(64, b'\0'))
    open(listing, 'w').write(''.join(n + '\n' for n in more + have))
    print(f'{total} entries, and {len(more)} empty files make {mkdisc.DIRECTORY_HOLDS}')


def directory(cue):
    """The entries of DAYTONA as they come on the disc: (name, sector, size)."""
    img = cdimage.Image(os.path.join(os.path.dirname(cue), 'track01.bin'))
    return [(p[8:], lba, size) for p, lba, size, _ in img.records() if p.startswith('DAYTONA/') and not p.endswith('/')]


def wrong(table, files):
    """What is wrong with the table: an entry is the sector from the disc's start, the size, 4 bytes, the name."""
    bad = []
    for k, (name, lba, size) in enumerate(files):
        e = table[24 * (k + 2):][:24]
        got = (e[12:].split(b'\0')[0].split(b';')[0].decode('latin-1'), *struct.unpack('>II', e[:8]))
        if got != (name, lba + 150, size):
            bad.append(f'entry {k + 2}: {got}, not {(name, lba + 150, size)}')
    return bad


def walk(cue, name):
    from cpu_med import COURSES, Mednafen, race_state, symbols
    out = os.path.join(ROOT, 'build', 'scratch', 'files_test', name)
    os.makedirs(out, exist_ok=True)
    main = symbols(os.path.join(ROOT, 'build', 'main', 'main.elf'))
    race = symbols(os.path.join(ROOT, 'build', 'race', 'race.elf'))
    files, bad, been = directory(cue), [], set()
    print(f'{len(files) + 2} entries in the directory', flush=True)
    m = Mednafen(cue, 'files_' + name)
    try:
        def look(what, expect=None):
            n = m.word(main['program_number'], '>H')
            before = m.word(main['frame_count'])
            m.frames(20)
            still = m.word(main['frame_count']) == before
            faults = wrong(m.read(TABLE, 24 * (len(files) + 2)), files)
            if still:
                faults.append('the main loop stands still')
            if expect and n != expect:
                faults.append(f'program {n}, not {expect}')
            m.shot(os.path.join(out, what + '.png'))
            been.add(n)
            print(f'{what}: {PROGRAMS.get(n, n)}; {"; ".join(faults[:3]) or "right"}', flush=True)
            bad.extend(faults)

        states = os.path.join(out, 'states')
        for course in COURSES:                  # the first of them boots, by way of the backup check and the attract
            race_state(m, course, states)
            m.frames(700)                       # it is still loading
            look('race_' + course, 4)
        for k in range(7):                      # what the main menu leads to
            m.load(os.path.join(states, 'course_select.mcs'))
            m.frames(2)
            m.tap('B', 300)
            for _ in range(k):
                m.tap('DOWN', 30)
            m.tap('C', 400)
            look(f'menu_{k}', 3)
            if k == 2:                          # both players choose the first of everything
                pads = os.path.join(m.ipc, 'pads.txt')
                with open(pads, 'w', newline='\n') as f:
                    f.write('frame=1 PRESS C\nframe=7 RELEASE C\nframe=11 PRESS P2_C\nframe=17 RELEASE P2_C\n')
                for _ in range(40):
                    if m.word(main['program_number'], '>H') == 4:
                        break
                    m.send(f'input_playback {pads}', 'ok input_playback')
                    m.frames(80)
                m.frames(1500)
                look('two_player', 4)
        for result, then in ENDS:
            race_state(m, COURSES[0], states)
            m.frames(300)
            for label, kind, v in (('ATTRACT_RESULT', 'B', result), ('RACE_PHASE', 'B', 6), ('RACE_STATE', 'B', 0)):
                m.send(f'poke {race[label]:08X} ' + ' '.join(f'{b:02X}' for b in struct.pack('>' + kind, v)), 'ok poke')
            m.frames(1500)
            look(f'after_{PROGRAMS[then]}', then if then != 1 else None)
    finally:
        m.quit()
    print('programs seen:', ' '.join(PROGRAMS.get(n, str(n)) for n in sorted(been)))
    print('every file is found and every program loads' if not bad else f'{len(bad)} faults')
    sys.exit(bool(bad))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('do', choices=('fill', 'walk'))
    ap.add_argument('path')
    ap.add_argument('name', nargs='?', default='walk')
    a = ap.parse_args()
    fill(a.path) if a.do == 'fill' else walk(a.path, a.name)


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('walk',))
