"""Where things are in the main program (DAYTONA/0), for the code and tools outside src/main that name them.

The main program is built from src/main (tools/build_prog.py), and what is in it can move. The programs built
from source write main_<label> for what they call and read there; the tools that build them take the addresses
from the .elf beside the build, build/main/main.bin's or MAIN=<main.bin>'s, and pass them to the linker. Code that
tools assemble by themselves writes MAIN_<label>, and so does C.
"""
import functools
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import race_syms  # noqa: E402
import shared_syms  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MAIN = os.environ.get('MAIN') or os.path.join(ROOT, 'build', 'main', 'main.bin')


@functools.lru_cache(None)
def labels():
    elf = os.path.splitext(MAIN)[0] + '.elf'
    if not os.path.exists(elf):
        sys.exit(f'{elf} is missing: make main')
    return {n: a for n, a in race_syms.elf_labels(elf).items() if re.fullmatch(r'[A-Za-z_]\w*', n)}


def at(label):
    """Where a label of the main program is."""
    if label not in labels():
        sys.exit(f'src/main has no label {label} (tools/main_syms.py)')
    return labels()[label]


def named(asm):
    """Assembly with each MAIN_<label> replaced by its address."""
    return re.sub(r'\bMAIN_(\w+)', lambda m: f'0x{at(m[1]):08X}', asm)


def defines():
    """The labels as C macros, MAIN_<label>, and the names of src/shared.s."""
    return ''.join(f'#define MAIN_{n} 0x{a:08X}\n' for n, a in sorted(labels().items())) + shared_syms.defines()


def linker_names(path):
    """Writes the labels as main_<label> for the linker, which reads the file like an object."""
    with open(path, 'w') as f:
        f.write(''.join(f'main_{n} = 0x{a:08X};\n' for n, a in sorted(labels().items())))
    return path
