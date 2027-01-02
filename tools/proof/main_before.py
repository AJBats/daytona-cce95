"""The main program the before raced with, for tools/driving_test.py: where its labels were, and its source.

The race program is built against the main program that goes on the disc (tools/main_syms.py), whose functions can
move. The proof compares the race with one built when none had. So the race's object file is linked again, with
the labels where they were then (main_before.json), and that is what is proven: the two links differ in nothing but
where the main program's labels are.

What the race calls in the main program has to be the before's too. Every file of src/main it can get to, from
the labels it names, from label to label, is compared with its text then, comments left out.

Then the source got names where it had numbers (docs/ram_map.md), and some labels got new ones. The program stayed
the same, byte for byte, so the files as they were on that day stand for the before's, and so do the new labels.

usage: main_before.py [--renamed <tree>]
  Writes main_before.json from src/main and build/main as they are. That was done when the main program's build was
  the patched DAYTONA/0, byte for byte (SHA-1 7c6a8611...). Only for a before of the driving test that is a new one.
  --renamed adds the names: <tree> is a checkout from before them with its main program built. The files that are the before's
  there are the before's here if the two programs are the same, and only then is it written.
"""
import functools
import glob
import hashlib
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import build_race  # noqa: E402
import main_syms  # noqa: E402
import race_syms  # noqa: E402
import tuning_syms  # noqa: E402

RECORD = os.path.join(ROOT, 'tools', 'proof', 'main_before.json')
SRC = os.path.join(ROOT, 'src', 'main')
# Files the race gets to that have changed since: what in them did, and the digest of what was looked at
ALIGNED = 'the same data, with its alignment said'
CHANGED = {
    'asm/DAT_06008D88.s': (ALIGNED, '62d84de802c5ec7b2f3340a97d5320e3f6ed7465'),
    'asm/DAT_06008EDC.s': (ALIGNED, '3679a70d7e2458c7038c449cfea3ac1ff654bc7b'),
    'asm/DAT_06010AB8.s': ('the same data, with DAT_06011AC4.s and DAT_0601315C.s, which stood behind it, joined to it, and '
                           'the control of the coach\'s song 24, in the place of a byte of filler; a label on '
                           'the last two bytes of smpc_console_info, which nothing used; pick_attract\'s last pick; the name of LETTERS.SND; and '
                           'the control of song 25 and arcade_lines, a byte, for the arcade\'s own coach lines',
                           '6cbfb4d015e921ad2d940202d3459e545ab387c4'),
    'asm/DAT_06013D20.s': (ALIGNED, '08cc7bfb59dc736997fdeff9e44bad956b97c97f'),
    'asm/DAT_06019788.s': ('the same data, with DAT_06019794.s, which stood behind it, joined to it; and the '
                           'map of sound set 8, the name entry\'s; and that of set 7, a file for each place', '420b2d826486944118db2601bbe3331c1276b9ac'),
    'gfs/unused_gfs_amount_in.s': ('two constants that stood behind load_attract_half are here now',
                                   'b3bdb0486229459c84043bae865baadc96b7383e'),
    'load/init_files.s': ('the list of the disc\'s files holds 432, not 256; it runs at the start only',
                          'f5552ef2ebcafbc5103a8c5d983099733cad2bfb'),
    'load/load_attract_half.s': ('what was left of CCE\'s constants behind it is gone, and an address got a label; it is '
                                 'the attract\'s load', 'ddf2cd2df8d8df104e8c905f975160d6da9f000d'),
    'sound/load_sounds.s': ('the race\'s sound file by the coach the player chose, DUSA\'s or CCE\'s, and sound set 8, the name '
                            'entry\'s, beside the others; the rest is the same', '52baa5706e2fb7ff926ffaf5481b475e9c920841'),
    'slave/slave_loop.s': ('the slave\'s interrupts are off: their handler only returned; the jobs it runs are the same',
                           'b229e41d6b5bf672841ff353b5f814e9e3db549f'),
    'timer/timer_start.s': ('timer_read.s, whose first instruction is timer_start\'s last, joined to it',
                            '60cc19bb10f9de78f96f8be0863f683b7d8c80c4'),
    'main/check_soft_reset.s': ('the constant behind it that says how much init_all clears at the start',
                                'db64c649bf6dabd852208101520c717459c2ac78'),
    'main/pal_step.s': ('new: the race\'s extra step on a 50 Hz Saturn. The race only names its bytes',
                        'ab3427fec53727d0950badc5706e42b6b1ffc54f'),
    'main/print_exception.s': ('CCE\'s own again; the crash screen takes its place',
                               '8d5665aaf49ae318d31c7c3bb71e8c2c56ff7ea8'),
    'padport/pad_port_interrupt.s': ('the first answer\'s minute and second are kept too, for pick_attract; once, at the start',
        '2cb0424d388137132bd7c08e78dd255171aff0ae'),
    'program/next_program.s': ('the attract\'s next demo calls pick_attract, before the race program is loaded, and the name '
                               'entry loads sound set 8, not 2', '673625252254f099e138bd3b2737bfe0aa845fce'),
    'program/pick_attract.s': ('new: the attract\'s choice at ATTRACT MODE : RANDOM; no race calls it',
        'a227940707f43e814421f448718e5eb9a25fd3ff'),
    'tables/racing_lines.s': ('new: two tables of the arcade\'s computer cars, from src/race/ai/arcade_speeds.h; the drives have '
                              'them in their memory (TABLES)', 'a9cc27fa542ae222bb139922786f8e89944adcec'),
    'sound/play_sound.s': ('sound set 8 has set 2\'s controls; the others are as they were',
                           '827be9c1a73d985e343f9fa4969529dbe7246efe'),
    'sound/send_sound_command.s': ('the address of LETTERS.SND\'s name beside GOAL.SND\'s; the code is the same',
                                   'f9c2bf3a17c415aae3692ec85505b7ac8c8e60c5'),
}

# The main program's labels that are new since, and where the before's gets them: bytes that nothing uses, 0 in every memory
# the drives start from. arcade_lines is 0 without the arcade's ROM. PAL's are 0 at 60 Hz, where the race takes a step a
# picture (src/main/main/pal_step.s)
NEW = {'extra_step_allowed': 0x0601AFF0, 'extra_step': 0x0601AFF1, 'tween': 0x0601AFF2, 'pal_pictures': 0x0601AFF3,
       'link_pal': 0x0601AFF4, 'racing_lines': 0x06019A24, 'line_speeds': 0x0601A418, 'arcade_lines': 0x0601AFF5}
# Those of them that are tables, and their bytes: the drives' memory gets them there (tools/proof/drive.py)
TABLES = {'racing_lines': 2546, 'line_speeds': 2546}


@functools.lru_cache(None)
def tables():
    """[(where NEW has it, the bytes the main program has)] of each of TABLES."""
    data, base = open(main_syms.MAIN, 'rb').read(), main_syms.at('program_base')
    return [(NEW[n], data[main_syms.at(n) - base:][:size]) for n, size in TABLES.items()]


def sources(src=SRC):
    """{file: its text without comments, blank lines and filler}"""
    out = {}
    for path in glob.glob(os.path.join(src, '**', '*.s'), recursive=True):
        text = re.sub(r'/\*.*?\*/', '', open(path).read(), flags=re.S)
        # what only the PROBE=1 disc has
        text = re.sub(r'^ *\.ifdef VDP1_LATE\n.*?^ *\.else\n(.*?)^ *\.endif\n', r'\1', text, flags=re.S | re.M)
        lines = [' '.join(line.split()) for line in text.splitlines()]
        out[os.path.relpath(path, src).replace(os.sep, '/')] = '\n'.join(x for x in lines if x)
    return out


def digest(text):
    return hashlib.sha1(text.encode()).hexdigest()


def reached(files, start):
    """The files that hold start's labels, and those their code and data name, on and on."""
    home, uses = {}, {}
    for name, text in files.items():
        for m in re.finditer(r'^([A-Za-z_.][\w.]*):|\.set ([A-Za-z_]\w*),', text, re.M):
            home[m[1] or m[2]] = name
    for name, text in files.items():
        uses[name] = {home[w] for w in re.findall(r'[A-Za-z_.][\w.]*', text) if w in home}
    todo, seen = [home[x] for x in start if x in home], set()
    while todo:
        name = todo.pop()
        if name not in seen and not name.count('/') == 0:
            seen.add(name)
            todo += uses[name]
    return seen


def called(race):
    """The main program's labels that a build of the race program names."""
    nm = subprocess.run([build_race.TOOLS + 'nm', '-u', os.path.splitext(race)[0] + '.o'], check=True,
                        capture_output=True, text=True).stdout
    return sorted(w[len('main_'):] for w in nm.split() if w.startswith('main_'))


def check(race):
    """(files the race gets to, those that aren't the before's)"""
    record = json.load(open(RECORD))
    files = sources()
    mine = reached(files, called(race))
    return mine, sorted(f for f in mine if digest(files[f]) not in (
        record['files'].get(f), CHANGED.get(f, ('', ''))[1], record['renamed']['files'].get(f)))


# The race program with its variables away from everything else (variables.APART)
APART_SCRIPT = """OUTPUT_FORMAT("elf32-sh")
OUTPUT_ARCH(sh)
SECTIONS
{
    . = 0x06028000;
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    . = ALIGN(. + 8, 16) - 8;
    .tables : { *(.tables) }
    program_end = .;
    . = 0x%08X;
    .variables (NOLOAD) : { *(.bss) *(.far) }
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame) *(.data*) }
}
"""


def relink(race, out, apart=None):
    """The race program with the main program where it was: its .bin and .elf at out. apart: put its variables there."""
    record = json.load(open(RECORD))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    stem = os.path.splitext(out)[0]
    with open(stem + '_main.ld', 'w') as f:
        f.write(''.join(f'main_{n} = 0x{a:08X};\n' for n, a in (record['labels'] | record['renamed']['labels'] | NEW).items()))
    script = os.path.join(ROOT, 'src', 'race', 'race.ld')
    if apart:
        script = stem + '_apart.ld'
        with open(script, 'w') as f:
            f.write(APART_SCRIPT % apart)
    subprocess.run([build_race.TOOLS + 'ld', '-T', script,
                    os.path.splitext(race)[0] + '.o', stem + '_main.ld',
                    tuning_syms.linker_names(stem + '_tuning.ld'), '-o', stem + '.elf'], check=True)
    subprocess.run([build_race.TOOLS + 'objcopy', '-O', 'binary', stem + '.elf', out], check=True)
    return out


def renamed(tree):
    """Adds the names the source got since tree, where the program is the same."""
    record = json.load(open(RECORD))
    old, new = (os.path.join(t, 'build', 'main', 'main') for t in (tree, ROOT))
    assert open(old + '.bin', 'rb').read() == open(new + '.bin', 'rb').read(), 'the two main programs are not the same'
    old_files, files = sources(os.path.join(tree, 'src', 'main')), sources()
    was = {f for f, t in old_files.items() if digest(t) in (record['files'].get(f), CHANGED.get(f, ('', ''))[1])}
    old_labels, labels = race_syms.elf_labels(old + '.elf'), race_syms.elf_labels(new + '.elf')
    before = {}  # where a label is now: where it was then
    for n, a in old_labels.items():
        if n in record['labels']:
            before.setdefault(a, set()).add(record['labels'][n])
    end = max(a for a in old_labels.values() if a < 0x06020000)
    names = {}
    for n, a in labels.items():
        if n in record['labels'] or not re.fullmatch(r'[A-Za-z_]\w*', n):
            continue
        if not old_labels['program_base'] <= a <= end:
            names[n] = a  # a place outside the program, the same then and now
        elif len(before.get(a, ())) == 1:
            names[n], = before[a]
    record['renamed'] = {'labels': dict(sorted(names.items(), key=lambda x: (x[1], x[0]))),
                         'files': {f: digest(files[f]) for f in sorted(was & files.keys())
                                   if files[f] != old_files[f]}}
    with open(RECORD, 'w') as f:
        json.dump(record, f, indent=0)
        f.write('\n')


def main():
    if sys.argv[1:2] == ['--renamed']:
        return renamed(sys.argv[2])
    build = os.path.join(ROOT, 'build', 'main', 'main')
    data = open(build + '.bin', 'rb').read()
    assert hashlib.sha1(data).hexdigest().startswith('7c6a8611'), 'not the main program the before raced with'
    labels = {n: a for n, a in race_syms.elf_labels(build + '.elf').items() if re.fullmatch(r'[A-Za-z_]\w*', n)}
    with open(RECORD, 'w') as f:
        json.dump({'labels': dict(sorted(labels.items(), key=lambda x: (x[1], x[0]))),
                   'files': {n: digest(t) for n, t in sorted(sources().items())},
                   'renamed': {'labels': {}, 'files': {}}}, f, indent=0)
        f.write('\n')


if __name__ == '__main__':
    main()
