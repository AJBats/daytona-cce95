#!/usr/bin/env python3
"""Compares the map of RAM (tools/ram_map.py) with a recording of who used each byte.

    python3 tools/ram_map_check.py build/ram_map/merged

The recording is of our Mednafen fork's branch access-map: a file of accesses per program, <program>.acm. Every
instruction that touches a FREE place is listed, but for those that clear or load whole areas (WHOLE). The recording has to be of
the same build as the programs in build/, or the names are wrong."""
import bisect
import os
import struct
import sys

import numpy as np

import ram_map

ROW = np.dtype([('kind', 'u1'), ('who', 'u1'), ('width', 'u1'), ('z', 'u1'), ('pc', '<u4'), ('first', '<u4'),
                ('last', '<u4'), ('stride', '<u4')])
FETCHED = 5  # taken into the pipeline, run or not
# What clears or fills more than it uses.
WHOLE = {'init_vdp2', 'clear_screens', 'crash_screen', 'BIOS', 'init_vdp1_list', 'clear_variables'}
IN_ATTRACT = ('in a race', 'when neither credits nor title show')


def rows(path):
    data = open(path, 'rb').read()
    if data[:4] != b'ACM1':
        sys.exit('%s is not a recording' % path)
    found = np.frombuffer(data, ROW, struct.unpack_from('<I', data, 4)[0], 168)
    return found[found['kind'] != FETCHED]


def touches(row, first, last):
    """The bytes of first..last that a row touches, or none."""
    a, b, width, stride = int(row['first']), int(row['last']), int(row['width']), int(row['stride'])
    if a == b or stride <= width:
        return (max(a, first), min(b + width - 1, last)) if a <= last and b + width > first else None
    at = np.arange(a, b + 1, stride)
    at = at[(at + width > first) & (at <= last)]
    return (max(int(at[0]), first), min(int(at[-1]) + width - 1, last)) if len(at) else None


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main_end, program_ends = ram_map.ends()
    main_labels = ram_map.labels('main')[0]
    bad = 0
    for name in ram_map.PROGRAMS + ('attract',):
        program = 'race' if name == 'attract' else name
        own = [l for l in ram_map.labels(program)[0] if not l[1].startswith(('main_', 'MAIN_'))]

        def function(pc):
            if pc < 0x100000:
                return 'BIOS'
            table = main_labels if 0x06005200 <= pc < main_end else own if 0x06028000 <= pc < program_ends[program] else None
            return table[bisect.bisect(table, (pc, '~')) - 1][1] if table else '%08X' % pc

        seen = rows(os.path.join(sys.argv[1], name + '.acm'))
        for _, first, last, what, when in ram_map.rows_for(program, main_end, program_ends):
            if not what.startswith('FREE') or (name == 'attract' and when in IN_ATTRACT):
                continue
            a, b = (first & 0x1FFFFFFF, last & 0x1FFFFFFF) if first >> 28 == 2 else (first, last)
            near = seen[(seen['last'].astype(np.int64) + seen['width'] > a) & (seen['first'] <= b)]
            users = {}
            for row in near:
                hit = touches(row, a, b)
                who = function(int(row['pc']))
                if hit and who not in WHOLE:
                    old = users.get(who, hit)
                    users[who] = (min(old[0], hit[0]), max(old[1], hit[1]))
            for who, (x, y) in sorted(users.items()):
                print('%s: %s uses %08X-%08X, in %08X-%08X %s%s' % (name, who, x, y, first, last, what,
                                                                     ' (%s)' % when if when else ''))
                bad += 1
    print('%d uses of a free place' % bad)


if __name__ == '__main__':
    main()
