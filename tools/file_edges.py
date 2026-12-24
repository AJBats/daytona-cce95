#!/usr/bin/env python3
"""Look for data the source cuts in two, or doesn't keep aligned: what breaks when code moves and the assembler can't tell.

usage: file_edges.py [name ...]      (main, menu, name, backup, result2p and ending by default)

For each program built in build/<name>:
- data at the end of a file that may go on in the next: the file ends with a labelled table and the next starts with data;
- two data files in a row: something that indexes past the end of the first would have to find the second there;
- data that stands on a multiple of 4 now, or has whole addresses in it, with no .balign 4 between it and the code before
  it (or its file's start): one instruction more and it's at an odd half. The BIOS's backup library stops the program over
  that. Words that are read as words (.L_wpool) are left out.
Prints each place, and exits with 1 if there is one.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build_race import ROOT  # noqa: E402
from race_syms import elf_labels  # noqa: E402

DATA = re.compile(r'\s*\.(byte|2byte|4byte|space|ascii|asciz)\b')

# files that end with a table we know the length of, from the code that reads it
WHOLE = {'src/main/dma/cache_forget.s': 'sound_value_groups is two addresses',
         'src/name/save/copy_name.s': 'course_sections is a byte for each of the five courses',
         'src/result2p/runtime/divide_long.s': 'no_time_text is a text with its end'}


def lines(path):
    text = re.sub(r'/\*.*?\*/', '', open(os.path.join(ROOT, path)).read(), flags=re.S)
    return [x for x in (line.strip() for line in text.splitlines()) if x]


def is_data(x):
    return bool(DATA.match(x))


def places(name):
    labels = elf_labels(os.path.join(ROOT, 'build', name, name + '.elf'))
    files = re.findall(r'\.include "(src/.*?\.s)"', open(os.path.join(ROOT, 'src', name, name + '.s')).read())
    files = [f for f in files if not f.endswith('/names.s')]
    body = {f: lines(f) for f in files}
    for f, after in zip(files, files[1:]):
        first = next((x for x in body[after] if not x.startswith(('.global', '.balign')) and not x.endswith(':')), '')
        if not is_data(first) or f in WHOLE:
            continue
        tail = [x for x in body[f] if not x.startswith(('.global', '.balign'))]
        last = max((i for i, x in enumerate(tail) if x.endswith(':') and not x.startswith('.L')), default=0)
        if tail[-1:] and is_data(tail[-1]) and all(is_data(x) for x in tail[last + 1:]):
            yield f'{f} ends with {tail[last]} and {after} goes on with data'
    for f in files:
        kept = False
        for x, then in zip(body[f], body[f][1:] + ['']):
            if x.startswith('.balign 4'):
                kept = True
            elif x.endswith(':'):
                name = x[:-1]
                if not kept and is_data(then) and not name.startswith('.L_wpool') and labels.get(name, 1) % 4 == 0:
                    yield f'{f}: {name} is at a multiple of 4 by chance'
                    kept = True
            elif x.startswith('.4byte') and not kept:
                yield f'{f}: "{x}" has no .balign 4 before it'
                kept = True
            elif not x.startswith('.'):
                kept = False


def main():
    found = 0
    for name in sys.argv[1:] or ['main', 'menu', 'name', 'backup', 'result2p', 'ending']:
        for p in places(name):
            print(p)
            found += 1
    print(f'{found} places to look at')
    sys.exit(found > 0)


if __name__ == '__main__':
    main()
