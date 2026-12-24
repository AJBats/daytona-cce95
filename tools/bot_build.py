"""The driving bot (src/bot/, docs/bot.md) as DAYTONA/BOT.BIN, for the 4 MB cart at 02400000.

usage: bot_build.py <files dir>          writes <files dir>/DAYTONA/BOT.BIN, listed in PATCHED.txt
       bot_build.py --disc <disc dir>    rebuilds it and writes it over the BOT.BIN in a disc that
                                         make disc BOT=1 built (the data track's sectors in place)

The racing lines come from build/bot/lines/<course>.csv (tools/bot_lines.py); a course without one
gets an empty line, and the driver only holds the gas there. BOT.BIN is padded to SIZE so a rebuilt
bot fits the disc's file in place.
"""
import math
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import main_syms  # noqa: E402
import menu_syms  # noqa: E402
import prog_syms  # noqa: E402
import race_syms  # noqa: E402

GCC = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin')
SRC = os.path.join(ROOT, 'src', 'bot')
WORK = os.path.join(ROOT, 'build', 'bot', 'obj')
LINES = os.path.join(ROOT, 'build', 'bot', 'lines')
COURSES = ['t7', 'dino', 'sea', 'np', 'desert']
SIZE = 0x40000
MAGIC = b'BOT1'


def lines_c():
    out = ['/* written by tools/bot_build.py from build/bot/lines/ */', '#include "bot.h"', '',
           'const unsigned short atan_table[65] = {']
    out.append('    ' + ', '.join(str(round(math.atan(i / 64) * 65536 / (2 * math.pi))) for i in range(65)) + ',')
    out.append('};')
    entries = []
    for c in COURSES:
        path = os.path.join(LINES, f'{c}.csv')
        rows = [r.split(',') for r in open(path).read().split()[1:]] if os.path.exists(path) else []
        if rows:
            for name, col in (('x', 0), ('z', 1)):
                out.append(f'static const int {c}_{name}[{len(rows)}] = {{')
                out += ['    ' + ', '.join(r[col] for r in rows[i:i + 8]) + ',' for i in range(0, len(rows), 8)]
                out.append('};')
            out.append(f'static const short {c}_kmh[{len(rows)}] = {{')
            out += ['    ' + ', '.join(r[2] for r in rows[i:i + 16]) + ',' for i in range(0, len(rows), 16)]
            out.append('};')
            top = sorted(int(r[2]) for r in rows)[len(rows) * 9 // 10]
            entries.append(f'    {{ {c}_x, {c}_z, {c}_kmh, {len(rows)}, {top} }},')
        else:
            entries.append('    { 0, 0, 0, 0, 0 },')
    out += ['', 'const struct line lines[5] = {'] + entries + ['};', '']
    return '\n'.join(out)


def build():
    os.makedirs(WORK, exist_ok=True)
    gen = os.path.join(WORK, 'lines.c')
    open(gen, 'w').write(lines_c())
    open(os.path.join(WORK, 'main_places.h'), 'w').write(main_syms.defines())
    open(os.path.join(WORK, 'race_places.h'), 'w').write(race_syms.variable_defines())
    open(os.path.join(WORK, 'menu_places.h'), 'w').write(menu_syms.defines())
    open(os.path.join(WORK, 'name_places.h'), 'w').write(prog_syms.defines('name'))
    env = dict(os.environ, PATH=GCC + os.pathsep + os.environ['PATH'])
    elf, binf = os.path.join(WORK, 'bot.elf'), os.path.join(WORK, 'bot.bin')
    run = lambda *cmd: subprocess.run(cmd, env=env, check=True)
    run(os.path.join(GCC, 'sh2eb-elf-gcc'), '-m2', '-mb', '-Os', '-fomit-frame-pointer', '-ffreestanding', '-nostdlib',
        '-Wall', '-I', SRC, '-I', WORK, '-T', os.path.join(SRC, 'bot.ld'), '-Wl,-e,_bot_init', '-Wl,--no-warn-rwx-segments',
        '-Wl,-Map,' + os.path.join(WORK, 'bot.map'), '-o', elf,
        os.path.join(SRC, 'bot.c'), os.path.join(SRC, 'drive.c'), gen, '-lgcc')
    run(os.path.join(GCC, 'sh2eb-elf-objcopy'), '-O', 'binary', '-j', '.blob', elf, binf)
    blob = open(binf, 'rb').read()
    assert blob[:4] == MAGIC, blob[:4]
    assert len(blob) <= SIZE, f'{len(blob)} bytes, room for {SIZE}'
    return blob + bytes(SIZE - len(blob)), len(blob)


def to_files(dst):
    blob, used = build()
    os.makedirs(os.path.join(dst, 'DAYTONA'), exist_ok=True)
    open(os.path.join(dst, 'DAYTONA', 'BOT.BIN'), 'wb').write(blob)
    listing = os.path.join(dst, 'PATCHED.txt')
    have = open(listing).read().split() if os.path.exists(listing) else []
    have += [n for n in ['DAYTONA/BOT.BIN'] if n not in have]
    open(listing, 'w').write(''.join(n + '\n' for n in sorted(have)))
    print(f'the bot: {used} bytes of {SIZE} in DAYTONA/BOT.BIN, for 02400000')


def to_disc(disc):
    import cdimage
    blob, used = build()
    cue = [f for f in os.listdir(disc) if f.endswith('.cue')][0]
    data = re.findall(r'FILE "([^"]+)"', open(os.path.join(disc, cue)).read())[0]
    path = os.path.join(disc, data)
    img = cdimage.Image(path)
    files = {p.upper().lstrip('/'): (lba, size) for p, lba, size in img.files()}
    lba, size = files['DAYTONA/BOT.BIN']
    assert size == SIZE, f'the disc\'s BOT.BIN is {size} bytes, not {SIZE}: make disc BOT=1 again'
    img.write(lba, blob)
    img.save(path)
    print(f'the bot: {used} bytes written over DAYTONA/BOT.BIN in {path}')


if __name__ == '__main__':
    if sys.argv[1] == '--disc':
        to_disc(sys.argv[2])
    else:
        to_files(sys.argv[1])
