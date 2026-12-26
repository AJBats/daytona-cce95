"""The CPU trace of a trace disc (make disc TRACE=1): src/trace/trace.s and a door for each stage as DAYTONA/CRASH.BIN,
and the calls of the stages' routines pointed at their doors.

usage: cpu_trace_build.py <files dir> [--out build/trace] [--elfs build]
  Run on the disc's files, once every other step has written them. The stages are tools/cpu_trace_stages.txt's. A
  stage's calls are found by the aligned constants that hold its routine's address, in the main program and the race
  program there; a bsr to it has none and stays as it is. Nothing else of either program changes, so both keep their
  places in memory and in the cache. Leaves <out>/stages.json for tools/cpu_trace.py.
"""
import argparse
import json
import os
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from cpu_med import symbols  # noqa: E402

BIN = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin', 'sh2eb-elf-')
STAGES = os.path.join(ROOT, 'tools', 'cpu_trace_stages.txt')
PROGRAMS = {'main': ('DAYTONA/0', 0x06005200), 'race': ('DAYTONA/RACE.BIN', 0x06028000)}


def stages(path=STAGES):
    """[(label, kind)] in the file's order, the interrupts' last: a stage's number is its place."""
    rows = [line.split('#')[0].split() for line in open(path)]
    rows = [(r[0], r[1]) for r in rows if r]
    return [r for r in rows if r[1] != 'irq'] + [r for r in rows if r[1] == 'irq']


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('files')
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'trace'))
    ap.add_argument('--elfs', default=os.path.join(ROOT, 'build'), help="has main/main.elf and race/race.elf")
    a = ap.parse_args()
    build(a.files, a.out, a.elfs)


def build(files, out, elfs, path=STAGES, defs=(), other=None):
    """Writes CRASH.BIN and the race program with its calls pointed at the doors; stages.json; the symbols of the doors.
    defs: assembler symbols for src/trace/trace.s. other: (file, elf) of a second race program for the same doors, whose
    stages' addresses it gives back, in the stages' order, with this race program's."""
    os.makedirs(out, exist_ok=True)
    sym = {p: symbols(os.path.join(elfs, p, p + '.elf')) for p in PROGRAMS}
    at, end = sym['main']['crash_screen'], sym['main']['init_files']
    rows = stages(path)
    where = []
    for label, _ in rows:
        home = [p for p in PROGRAMS if label in sym[p]]
        if not home:
            sys.exit(f'{path}: neither program has {label}')
        where.append(sym[home[0]][label])
    first_irq = next((n for n, r in enumerate(rows) if r[1] == 'irq'), 127)
    source = [f'    .equ {n}, {v:#x}' for n, v in defs]
    source += [f'    .equ TRACE_FIRST_IRQ, {first_irq}', '    .include "src/trace/trace.s"']
    source += [f'    {"irq_door" if kind == "irq" else "door"} {n}' for n, (_, kind) in enumerate(rows)]
    source += ['    .balign 4', 'trace_targets:'] + [f'    .long 0x{w:08X}' for w in where]
    data, calls = {}, []        # calls: (program, offset, stage)
    for program, (name, start) in PROGRAMS.items():
        data[program] = bytearray(open(os.path.join(files, name), 'rb').read())
        for off in range(-start % 4, len(data[program]) - 3, 4):
            v = struct.unpack_from('>I', data[program], off)[0]
            if v in where:
                calls.append((program, off, where.index(v)))
    for n, (label, kind) in enumerate(rows):
        if not any(c[2] == n for c in calls):
            sys.exit(f'{path}: no constant holds the address of {label}: it is called by bsr only, or a trace '
                     f'build has been over {files} already')
        if kind == 'irq':
            source.insert(0, f'    .equ {label.upper()}_DOOR, trace_door_{n}')
    source += ['trace_main_calls:']
    source += [f'    .long 0x{PROGRAMS[p][1] + off:08X}, trace_door_{n}' for p, off, n in calls if p == 'main']
    source += ['    .long 0']
    asm = os.path.join(out, 'trace_all.s')
    open(asm, 'w', newline='\n').write('\n'.join(source) + '\n')
    base = os.path.join(out, 'trace')
    run = lambda *cmd: subprocess.run(cmd, check=True, cwd=ROOT)
    run(BIN + 'as', '-big', '-o', base + '.o', asm)
    run(BIN + 'ld', '-Ttext', f'{at:#x}', '-e', 'trace_init', '-o', base + '.elf', base + '.o')
    run(BIN + 'objcopy', '-O', 'binary', '-j', '.text', base + '.elf', base + '.bin')
    blob = open(base + '.bin', 'rb').read()
    blob += bytes(-len(blob) % 4)
    if at + len(blob) > end:
        sys.exit(f'the trace is {len(blob)} bytes, with room for {end - at}: fewer stages')
    ours = symbols(base + '.elf')
    # labels local to the file (t) are in symbols() too
    doors = [ours[f'trace_door_{n}'] for n in range(len(rows))]
    for program, off, n in calls:
        if program == 'race':
            struct.pack_into('>I', data['race'], off, doors[n])
    open(os.path.join(files, PROGRAMS['race'][0]), 'wb').write(data['race'])
    open(os.path.join(files, 'DAYTONA', 'CRASH.BIN'), 'wb').write(blob)
    json.dump({'stages': [[label, kind] for label, kind in rows],
               'at': {n: ours[n] for n in ('trace_on', 'trace_contexts')}},
              open(os.path.join(out, 'stages.json'), 'w'), indent=1)
    print(f'CPU trace: {len(rows)} stages, {len(calls)} calls pointed at it; {len(blob)} bytes of {end - at} at {at:08X}')
    if not other:
        return ours, rows, where, None
    name, elf = other
    there = symbols(elf)
    where_there = [there.get(label, w) for (label, _), w in zip(rows, where)]
    old = bytearray(open(name, 'rb').read())
    found = set()
    for off in range(0, len(old) - 3, 4):
        v = struct.unpack_from('>I', old, off)[0]
        if v in where_there:
            found.add(where_there.index(v))
            struct.pack_into('>I', old, off, doors[where_there.index(v)])
    lost = {n for p, _, n in calls if p == 'race'} - found
    if lost:
        sys.exit(f'{name}: no constant holds the address of {[rows[n][0] for n in lost]}')
    open(name, 'wb').write(old)
    return ours, rows, where, where_there


if __name__ == '__main__':
    main()
