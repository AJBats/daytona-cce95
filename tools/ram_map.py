#!/usr/bin/env python3
"""The map of all of the console's RAM: who has each place, and what is in it.

    python3 tools/ram_map.py                check the map: no gap, no overlap that isn't explained
    python3 tools/ram_map.py --write        check it, and write docs/ram_map.md
    python3 tools/ram_map.py 0605162A ...   what is at an address, for each program (needs the built programs)
    python3 tools/ram_map.py --disc DIR     check the ends of the files' places against the files of a disc

The table below is the map. Each program's own part goes from where it is loaded to where its source ends, and that is
read from the built program, so it stays right as the source grows. The check fails if two of a program's
rows cover the same byte without both saying when, or if a byte has no row.

A row: first address, last address, the programs that use it so, what it holds, and when (if only at times).
What starts with FREE: is room that nothing in the source uses, and with UNEXPLAINED: what we can't account for."""
import argparse, glob, os, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PROGRAMS = ('race', 'menu', 'name', 'backup', 'result2p', 'ending')
TITLES = {'race': 'the race', 'menu': 'the menu', 'name': 'the name entry', 'backup': 'the backup check',
          'result2p': 'the two-player result', 'ending': 'the staff roll'}
ALL = PROGRAMS
MENUS = ('menu', 'name', 'backup')
NOT_RACE = PROGRAMS[1:]

MAIN_END, PROGRAM_END = 'end of main', 'end of the program'

import build_race  # noqa: E402
from ram_map_table import BEHIND, FILES, HEAD, INSIDE, INTRO, NOTES, OPEN, REGIONS  # noqa: E402


def tool(name):
    for prefix in (build_race.TOOLS, 'sh-elf-'):
        try:
            subprocess.run([prefix + name, '--version'], capture_output=True, check=True)
            return prefix + name
        except (OSError, subprocess.CalledProcessError):
            pass
    sys.exit('%s%s not found' % (build_race.TOOLS, name))


def labels(program):
    """The built program's labels in order, [(address, name)], and where it ends."""
    elf = os.path.join(ROOT, 'build', program, program + '.elf')
    if not os.path.exists(elf):
        sys.exit('%s is missing: build the programs first' % elf)
    out = subprocess.run([tool('nm'), '-n', elf], capture_output=True, text=True, check=True).stdout
    found = []
    for line in out.splitlines():
        parts = line.split()
        if len(parts) == 3 and not parts[2].startswith('.L') and parts[1] not in 'Aa':
            found.append((int(parts[0], 16), parts[2]))
    sizes = subprocess.run([tool('size'), '-A', elf], capture_output=True, text=True, check=True).stdout
    end = max(int(p[1]) + int(p[2]) for p in (l.split() for l in sizes.splitlines())
              if len(p) == 3 and p[0].startswith('.') and p[0] != '.far' and int(p[2]))
    return found, end


def ends():
    main = labels('main')[1] + 2  # program_number stands behind it
    out = {}
    for p in PROGRAMS:
        end = labels(p)[1] + BEHIND.get(p, 0)
        out[p] = end + 3 & ~3
    return main, out


def rows_for(program, main_end, program_ends):
    marks = {MAIN_END: main_end, PROGRAM_END: program_ends[program]}
    out = []
    for region, rows in REGIONS:
        for row in rows:
            first, last, programs, what = row[:4]
            when = row[4] if len(row) > 4 else ''
            if program in programs:
                first = marks.get(first, first)
                last = marks[last] - 1 if last in marks else last
                out.append((region, first, last, what, when))
    return out


def check(main_end, program_ends):
    bad = 0
    for p in PROGRAMS:
        rows = rows_for(p, main_end, program_ends)
        for (name, lo, hi), _ in REGIONS:
            here = sorted((r for r in rows if r[0][0] == name), key=lambda r: (r[1], r[2]))
            at, last_when = lo, 'x'
            for _, first, last, what, when in here:
                if first > at:
                    print('%s: %08X-%08X has no row' % (p, at, first - 1)); bad += 1
                if first < at and not (when and last_when):
                    print('%s: %08X-%08X (%s) overlaps the row before' % (p, first, last, what)); bad += 1
                if last < first:
                    print('%s: %08X-%08X (%s) is the wrong way round' % (p, first, last, what)); bad += 1
                if last + 1 >= at:
                    at, last_when = last + 1, when
            if at <= hi:
                print('%s: %08X-%08X has no row' % (p, at, hi)); bad += 1
    return bad


def check_files(disc):
    bad = 0
    for name, (place, last) in FILES.items():
        path = os.path.join(disc, name)
        if not os.path.exists(path):
            print('%s is not in %s' % (name, disc)); bad += 1; continue
        if place + os.path.getsize(path) - 1 > last:
            print('%s goes to %08X, past %08X' % (name, place + os.path.getsize(path) - 1, last)); bad += 1
    return bad


def comments():
    """What the source says about each name: {program or '': {name: comment}}."""
    out = {}
    for path in glob.glob(os.path.join(ROOT, 'src', '**', '*.s'), recursive=True):
        rel = os.path.relpath(path, os.path.join(ROOT, 'src')).split(os.sep)
        names = out.setdefault(rel[0] if len(rel) > 1 else '', {})
        before = ''
        for line in open(path):
            m = re.match(r'(\w+):(?:\s*/\*\s*(.*?)\s*\*/)?', line) or \
                re.match(r'\s*\.set (\w+),[^/]*(?:/\*\s*(.*?)\s*\*/)?', line)
            if m:
                names.setdefault(m[1], m[2] or before)
                before = ''
            elif re.match(r'\s*/\*(.*?)\*/\s*$', line):
                before = line.strip()[2:-2].strip()
            elif not line.strip().startswith('.global'):
                before = ''
    return out


def sets():
    """The places with a name that aren't labels: {program or '': [(address, name)]}."""
    out = {}
    for path in [os.path.join(ROOT, 'src', f) for f in ('memory.s', 'shared.s')] + \
            glob.glob(os.path.join(ROOT, 'src', '*', 'memory.s')):
        rel = os.path.relpath(path, os.path.join(ROOT, 'src')).split(os.sep)
        owner = rel[0] if len(rel) > 1 else ''
        values = {n: v for v, n in out.get('', [])}
        for m in re.finditer(r'^\s*\.set (\w+), ([^/\n]+)', open(path).read(), re.M):
            value = eval(m[2], {}, values)
            values[m[1]] = value
            if not m[1].endswith(('_THROUGH', '_END', '_SIZE', '_BIT')) or value > 0x200000:
                out.setdefault(owner, []).append((value, m[1]))
    return out


def look_up(address, main_end, program_ends):
    if address >> 24 in (0x20, 0x22, 0x26):
        address &= ~0x20000000
    if address >> 20 in (0x05A, 0x05B, 0x05C, 0x05D, 0x05E, 0x05F):
        address |= 0x20000000
    print('%08X' % address)
    said, places, notes = {}, sets(), comments()
    for p in PROGRAMS:
        for _, first, last, what, when in rows_for(p, main_end, program_ends):
            if first <= address <= last:
                said.setdefault('%08X-%08X  %s%s' % (first, last, what, ' (%s)' % when if when else ''), []).append(p)
    for text, who in said.items():
        print('  %s: %s' % ('every program' if len(who) == len(PROGRAMS) else ', '.join(who), text))
    for p in ('main',) + PROGRAMS:
        found = [l for l in labels(p)[0] if not l[1].startswith(('main_', 'MAIN_'))]
        end = main_end if p == 'main' else program_ends[p]
        if found[0][0] <= address < end:
            near = [l for l in found if l[0] <= address]
            at = near[-1][0]
            for a, name in near:
                if a == at and name != 'program_end':
                    print('  %s: %s%s  %s' % (p, name, ' + 0x%X' % (address - a) if address > a else '',
                                               notes.get(p, {}).get(name, '')))
    for owner, found in sorted(places.items()):
        near = sorted(l for l in found if l[0] <= address and address - l[0] < 0x10000)
        for a, name in near[-1:]:
            print('  the nearest name before it%s: %s%s  %s' % (
                ' in src/%s/memory.s' % owner if owner else '', name,
                ' + 0x%X' % (address - a) if address > a else '', notes.get(owner, {}).get(name, '')))


def size(n):
    return '%d KB' % round(n / 1024) if n >= 10240 else '%.1f KB' % (n / 1024) if n >= 1024 else '%d' % n


def write(main_end, program_ends):
    out = [HEAD]
    loose = []
    for (name, lo, hi), rows in REGIONS:
        out += ['', '## %s, %08X to %08X' % (name, lo, hi), '']
        if name in NOTES:
            out += [NOTES[name], '']
        out += ['| From | To | Bytes | Program | What it holds |', '|---|---|---|---|---|']
        table = []
        for row in rows:
            first, last, programs, what = row[:4]
            when = row[4] if len(row) > 4 else ''
            split = [(p,) for p in programs] if PROGRAM_END in (first, last) else [programs]
            for who in split:
                marks = {MAIN_END: main_end, PROGRAM_END: program_ends[who[0]]}
                a = marks.get(first, first)
                b = marks[last] - 1 if last in marks else last
                whose = 'all' if len(who) == len(PROGRAMS) else 'all but the race' if who == NOT_RACE \
                    else ', '.join(TITLES[p] for p in who)
                table.append((a, b, whose, what, when))
        for a, b, whose, what, when in sorted(table, key=lambda r: (r[0], r[1])):
            text = what + (' *%s.*' % (when[0].upper() + when[1:]) if when else '')
            for word in ('FREE:', 'UNEXPLAINED:'):
                if what.startswith(word):
                    text = '**%s**%s' % (word[:-1].capitalize() + ':', text[len(word):])
                    loose.append((word, a, b, whose, text[len(word) + 5:].strip()))
            out.append('| %08X | %08X | %s | %s | %s |' % (a, b, size(b - a + 1), whose, text))
    out += ['', OPEN]
    for word, title in (('UNEXPLAINED:', '## What we can not explain'), ('FREE:', '## What is free')):
        if not any(k == word for k, *_ in loose):
            continue
        out += ['', title, '', INTRO[word], '', '| From | To | Bytes | Program | |', '|---|---|---|---|---|']
        out += ['| %08X | %08X | %s | %s | %s |' % (a, b, size(b - a + 1), w, t) for k, a, b, w, t in loose if k == word]
    out += ['', '## Room inside the programs', '',
            "Empty stretches in a program's own file. The code behind them can move up if they go.", '',
            '| From | To | Bytes | Program | Behind | |', '|---|---|---|---|---|---|']
    for p, label, keeps, what in INSIDE:
        found = [l for l in labels(p)[0] if not l[1].startswith(('main_', 'MAIN_'))]
        i = [n for _, n in found].index(label)
        a, b = found[i][0] + keeps, found[i + 1][0] - 1
        out.append('| %08X | %08X | %s | %s | %s | %s |' % (a, b, size(b - a + 1), TITLES.get(p, 'the main program'), label, what))
    path = os.path.join(ROOT, 'docs', 'ram_map.md')
    with open(path, 'w', newline='\n') as f:
        f.write('\n'.join(out) + '\n')
    print('wrote', os.path.relpath(path, ROOT))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('address', nargs='*', type=lambda s: int(s, 16))
    ap.add_argument('--write', action='store_true')
    ap.add_argument('--disc')
    args = ap.parse_args()
    main_end, program_ends = ends()
    if args.address:
        for a in args.address:
            look_up(a, main_end, program_ends)
        return
    bad = check(main_end, program_ends)
    if args.disc:
        bad += check_files(args.disc)
    if bad:
        sys.exit('%d mistakes in the map' % bad)
    print('every byte has a row, in each of the %d programs' % len(PROGRAMS))
    if args.write:
        write(main_end, program_ends)


if __name__ == '__main__':
    main()
