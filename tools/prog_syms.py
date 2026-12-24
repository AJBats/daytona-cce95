"""Where things are in the name entry, the backup check and the two-player result, for the tools outside src/ that name them.

They are built from src/name, src/backup and src/result2p (tools/build_prog.py), and what is in them can move.
The addresses are looked up by label in the .elf beside each build: build/<name>/<name>.bin's, or the one in
NAME_BIN, BACKUP_BIN or RESULT2P_BIN.
"""
import functools
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import race_syms  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FILES = {'name': 'NAME.BIN', 'backup': 'BKUP.BIN', 'result2p': 'RESULT2P.BIN'}


def built(prog):
    """The build that goes on the disc."""
    return os.environ.get(f'{prog.upper()}_BIN') or os.path.join(ROOT, 'build', prog, prog + '.bin')


@functools.lru_cache(None)
def labels(prog):
    elf = os.path.splitext(built(prog))[0] + '.elf'
    if not os.path.exists(elf):
        sys.exit(f'{elf} is missing: make {prog}')
    return race_syms.elf_labels(elf)


def at(prog, label):
    """Where a label of the program is."""
    if label not in labels(prog):
        sys.exit(f'src/{prog} has no label {label}')
    return labels(prog)[label]


def named(asm):
    """Assembly with each <program>.<label> (name.load_colours) replaced by its address."""
    return re.sub(r'\b(name|backup|result2p)\.([A-Za-z_]\w*)', lambda m: f'0x{at(m[1], m[2]):08X}', asm)


def defines(prog):
    """The labels as C macros, <PROGRAM>_<label>."""
    return ''.join(f'#define {prog.upper()}_{n} 0x{a:08X}\n' for n, a in sorted(labels(prog).items())
                   if re.fullmatch(r'[A-Za-z_]\w*', n))
