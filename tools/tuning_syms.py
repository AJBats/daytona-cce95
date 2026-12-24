"""Where the tables of CMVDATA.BIN are, for the race program that reads them.

They are built from src/tuning (tools/build_prog.py) and can move. The race writes tuning_<label>; the tools that
build it take the addresses from the .elf beside the tables' build, build/tuning/tuning.bin's or TUNING=<tuning.bin>'s.
"""
import functools
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import race_syms  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TUNING = os.environ.get('TUNING') or os.path.join(ROOT, 'build', 'tuning', 'tuning.bin')


@functools.lru_cache(None)
def labels():
    elf = os.path.splitext(TUNING)[0] + '.elf'
    if not os.path.exists(elf):
        sys.exit(f'{elf} is missing: make tuning')
    return {n: a for n, a in race_syms.elf_labels(elf).items() if re.fullmatch(r'[A-Za-z_]\w*', n)}


def linker_names(path):
    """Writes the labels as tuning_<label> for the linker, which reads the file like an object."""
    with open(path, 'w') as f:
        f.write(''.join(f'tuning_{n} = 0x{a:08X};\n' for n, a in sorted(labels().items())))
    return path
