"""The replay disc (make disc REPLAY=1, docs/replay.md): src/replay/replay.c as DAYTONA/REPLAY.BIN, the trace's doors for
it, and a second race program to race against.

usage: replay_build.py <files dir> [--before DIR]
  Run on the disc's files, once every other step has written them. The buttons are src/replay/<course>.txt, which
  tools/replay_run.py records.

A race is a line of RACES. The race program without the speedups comes from --before (build/race_old): race.elf, and in
files/ the disc's files as make disc RACE=<its race.bin> leaves them. A file of those that
differs from ours goes on the disc under a name of its own, which that race program asks for instead.
"""
import argparse
import os
import re
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cpu_trace_build  # noqa: E402
import main_syms  # noqa: E402
import race_syms  # noqa: E402
import shared_syms  # noqa: E402
from cpu_med import symbols  # noqa: E402

GCC = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin')
SRC = os.path.join(ROOT, 'src', 'replay')
WORK = os.path.join(ROOT, 'build', 'replay')
AT, END = 0x06019000, 0x0601B000        # sectors are loaded whole, so both ends are a sector's
RACES = [('t7', 1), ('t7', 0), ('dino', 1), ('dino', 0)]        # course, 1 without the speedups
TICKS = {'t7': 1300, 'dino': 1500}
# Programs and files a race doesn't load. The main program (0) holds one address in the race program, the attract's file name.
NOT_RACED = ('0', 'BKUP.BIN', 'CRASH.BIN', 'DEMOTTL.BIN', 'ENDING.BIN', 'NAME.BIN', 'NAMED.BIN', 'RESULT2P.BIN', 'SLCT.BIN')
COURSES = ['t7', 'dino', 'sea', 'np', 'desert']


def words(path):
    return [line.split() for line in open(path) if line.strip() and not line.startswith('#')]


def races_h(now, before):
    """The races, the settings and the doors' targets."""
    out = ['/* written by tools/replay_build.py */']
    for c in dict.fromkeys(c for c, _ in RACES):
        path = os.path.join(SRC, c + '.txt')
        runs = [(int(n), int(b, 16)) for n, b in words(path)] if os.path.exists(path) else [(TICKS[c], 1)]
        assert sum(n for n, _ in runs) == TICKS[c], f'{path}: not {TICKS[c]} ticks'
        runs = [(min(255, n - k), b) for n, b in runs for k in range(0, n, 255)]
        out.append(f'static const unsigned char {c}_buttons[] = {{ {", ".join(f"{n},{b}" for n, b in runs)} }};')
    out += [f'#define RACES {len(RACES)}', 'static const struct race races[RACES] = {']
    out += [f'    {{ {c}_buttons, {TICKS[c]}, {COURSES.index(c)}, {b} }},' for c, b in RACES] + ['};']
    parts, data = [], b''
    for at, h in words(os.path.join(SRC, 'shared.txt')):
        at, b = shared_syms.names()['SHARED'] + int(at, 16), bytes.fromhex(h)
        if parts and parts[-1][0] + parts[-1][1] == at:
            parts[-1][1] += len(b)
        else:
            parts.append([at, len(b)])
        data += b
    out.append('static const struct { unsigned int at, size; } shared_parts[] = { '
               + ', '.join(f'{{ {a:#x}, {n} }}' for a, n in parts) + ' };')
    out.append(f'static const unsigned char shared[] = {{ {", ".join(map(str, data))} }};')
    for name, targets in (('now', now), ('before', before)):
        out.append(f'static const unsigned int targets_{name}[] = {{ {", ".join(map(hex, targets))} }};')
    return '\n'.join(out) + '\n'


def hooks(files):
    """(constant in the main program, our routine): the calls that come to src/replay/replay.c."""
    data = open(os.path.join(files, 'DAYTONA', '0'), 'rb').read()
    base = cpu_trace_build.PROGRAMS['main'][1]
    found = []
    for label, ours in (('next_program', 'replay_next'), ('step_files', 'replay_tick'), ('pad_port_get', 'replay_pads')):
        v = main_syms.at(label)
        at = [base + k for k in range(-base % 4, len(data) - 3, 4) if struct.unpack_from('>I', data, k)[0] == v]
        if label == 'pad_port_get':
            at = [a for a in at if a == main_syms.at('read_pads_get')]
        assert len(at) == 1, f'{label}: {len(at)} constants hold its address'
        found.append((at[0], ours))
    return found


def add(files, name, data):
    open(os.path.join(files, 'DAYTONA', name), 'wb').write(data)
    listing = os.path.join(files, 'PATCHED.txt')
    have = set(open(listing).read().split()) | {'DAYTONA/' + name}
    open(listing, 'w').write(''.join(n + '\n' for n in sorted(have)))


def make_room(files):
    """The game's table of the disc's directory holds 256 files (DISC_DIRECTORY, at the end of work RAM low), and
    our disc has 252. The replays' files take the places of cars nobody drives here."""
    listing = os.path.join(files, 'PATCHED.txt')
    have = open(listing).read().split()
    keep = [n for n in have if not re.match(r'DAYTONA/PLCAR5[5-8]\.', n)]
    assert len(keep) < len(have), 'PLCAR55 to PLCAR58 are not among the files'
    open(listing, 'w').write(''.join(n + '\n' for n in keep))


def second_race(files, before):
    """The other race program as RACB.BIN, with its own files where they differ."""
    there = os.path.join(before, 'files')
    race = open(os.path.join(there, 'DAYTONA', 'RACE.BIN'), 'rb').read()
    read = lambda d, n: open(os.path.join(d, n), 'rb').read()
    ours, own = {}, []
    for n in open(os.path.join(there, 'PATCHED.txt')).read().split():
        if n.startswith('DAYTONA/') and n != 'DAYTONA/RACE.BIN' and n[8:] not in NOT_RACED \
                and read(there, n) != read(files, n):
            own.append(n[8:])
    grounds = {f'CS{COURSES.index(c)}_COL.BIN' for c in TICKS}
    for name in own:
        pattern = re.sub(r'^CS\d_', 'CSx_', name)
        if pattern != name and name not in grounds and name != 'CS12_COL.BIN':
            continue                    # a course that isn't raced
        stem, end = pattern.split('.')
        renamed = f'{stem[:-1]}Q.{end}'
        old = pattern.encode() + b'\0'
        if race.count(old) == 1:
            race = race.replace(old, renamed.encode() + b'\0')
        else:
            assert renamed.encode() + b'\0' in race, f'{name}: the race program names it {race.count(old)} times'
        add(files, renamed.replace('CSx', name[:3]), read(there, 'DAYTONA/' + name))
    print('RACB.BIN, and files of its own:', ' '.join(own) or 'none')
    add(files, 'RACB.BIN', race)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('files')
    ap.add_argument('--before', default=os.path.join(ROOT, 'build', 'race_old'))
    a = ap.parse_args()
    os.makedirs(WORK, exist_ok=True)
    found = hooks(a.files)              # before the doors go into the main program's constants, at boot
    make_room(a.files)
    second_race(a.files, a.before)
    defs = [('REPLAY', 1), ('REPLAY_AT', AT), ('LOAD_FILE', main_syms.at('load_file'))]
    doors, rows, now, before = cpu_trace_build.build(
        a.files, WORK, os.path.join(ROOT, 'build'), os.path.join(SRC, 'stages.txt'), defs,
        (os.path.join(a.files, 'DAYTONA', 'RACB.BIN'), os.path.join(a.before, 'race.elf')))
    kinds = [k for _, k in rows]
    first = lambda kind: kinds.index(kind)
    assert kinds[first('job'):first('irq')] == ['job'] * (first('irq') - first('job'))
    git = lambda *c: subprocess.run(['git', '-C', ROOT, *c], capture_output=True, text=True).stdout.strip()
    places = [f'#define TRACE_{n} {doors["trace_" + n]:#x}' for n in ('on', 'contexts', 'targets')]
    places += ['#define TRACE_CONTEXT_SIZE 104', f'#define STAGES {len(rows)}', f'#define FIRST_JOB {first("job")}',
               f'#define FIRST_IRQ {first("irq")}', f'#define BUILD "{git("rev-parse", "--short=7", "HEAD").upper()}"']
    places += [f'#define S_{label} {n}' for n, (label, _) in enumerate(rows)]
    w = lambda n, s: open(os.path.join(WORK, n), 'w', newline='\n').write(s)
    w('replay_places.h', '\n'.join(places) + '\n')
    w('main_places.h', main_syms.defines())
    w('race_places.h', race_syms.variable_defines())
    w('replay_races.h', races_h(now, before)
      + 'int replay_next(int);\nvoid replay_tick(void);\nvoid replay_pads(void *, void *);\n'
      + 'static const struct { unsigned int at; void *to; } hooks[] = { '
      + ', '.join(f'{{ {at:#x}, {n} }}' for at, n in found) + ' };\n')
    w('replay.ld', '''SECTIONS
{
    . = %#x;
    .blob : { *(.text.entry) *(.text .text.*) *(.rodata .rodata.*) *(.data .data.*) *(.bss .bss.* COMMON) . = ALIGN(4); }
    /DISCARD/ : { *(.comment) *(.note*) }
}
''' % AT)
    env = dict(os.environ, PATH=GCC + os.pathsep + os.environ['PATH'])
    elf, binf = os.path.join(WORK, 'replay.elf'), os.path.join(WORK, 'replay.bin')
    run = lambda *cmd: subprocess.run(cmd, env=env, check=True)
    run(os.path.join(GCC, 'sh2eb-elf-gcc'), '-m2', '-mb', '-Os', '-fomit-frame-pointer', '-ffreestanding', '-nostdlib',
        '-Wall', '-I', WORK, '-T', os.path.join(WORK, 'replay.ld'), '-Wl,-e,_replay_init',
        '-Wl,--no-warn-rwx-segments', '-o', elf, os.path.join(SRC, 'replay.c'), '-lgcc')
    run(os.path.join(GCC, 'sh2eb-elf-objcopy'), '-O', 'binary', '-j', '.blob', elf, binf)
    blob = open(binf, 'rb').read()
    print(f'replay: {len(RACES)} races; {len(blob)} bytes of {END - AT} at {AT:08X}')
    assert len(blob) <= END - AT
    add(a.files, 'REPLAY.BIN', blob + bytes(END - AT - len(blob)))


if __name__ == '__main__':
    main()
