"""The race program for prove.py: the "before" it is held to, where the game enters it, what is data in it."""
import bisect
import collections
import gzip
import hashlib
import io
import json
import os
import re
import struct
import subprocess
import sys
import tarfile
import time
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cave_check  # noqa: E402
import race_syms  # noqa: E402
from proof.prove import Image, Proof  # noqa: E402

# The race program all of this is measured against: the first one built from source, byte for byte the
# patched one before it. Built from git, so nothing done to src/race since can touch it.
BEFORE_COMMIT = '69686d8486002015bf457508006ab4b8af04ea8c'
BEFORE_SHA1 = 'c3647619c06915914f847f4e2285cd0a2d9cbc16'
PATCHES_COMMIT = BEFORE_COMMIT + '^'        # the last with the changes as patches

SH = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin', 'sh2eb-elf-')
OUT = os.path.join(ROOT, 'build', 'proof', 'before')

BASE, END = 0x06028000, 0x06051608
VARIABLES_END = 0x06056A58      # its variables, right behind it (tools/proof/variables.py)
# Of the before (it never changes), as tools/check_moves.py found them:
LOOKALIKES = {0x0602CE4C, 0x0604CA18, 0x0604FEA8, 0x06050004, 0x060500AC}
TABLES = [(0x06035314, 0x0603533C), (0x0604D1CC, 0x0604D380), (0x0604D3C0, 0x0604D438), (0x0604F684, END),
          (0x0603631C, 0x06036354)]     # the wheel's gains, over the core step 0604D434 still names
# Where two blocks of data meet that may be moved apart
SPLITS = (0x06043C20, 0x0604F684,
          0x06043CC0,       # course_list's constants end, one of which the attract writes; the next patch's follow
          0x06034D6C,       # the lens the camera writes ends (its own word, before the first car's constants)
          0x0602F7BE,       # the title's shake ends; a word of CCE's nothing loads follows
          0x06032AAC,       # the gas pedal's count of ticks ends; a pointer nothing loads follows
          0x0603C5C8,       # steer_hold's words for two players end; a pointer nothing loads follows
          0x0603C7E0,       # the window reflection's three longs end; constants of CCE's nothing loads follow
          0x0603CA8A,       # the word that says CCE's camera runs ends; the same
          0x0603E448)       # vdp1x's count and constants end; constants of the computer's cars follow
# Real instructions nothing reaches, right behind data. Any other word there that the listing has as one is a
# number that happens to read as one (06043F0E, 06043F88), and data runs on over it.
LEFTOVER = ((0x0602F7F8, 0x0602F814), (0x06033C26, 0x06033C30), (0x06033C94, 0x06033CBE), (0x060356D2, 0x060356DA),
            (0x060373F4, 0x0603740E), (0x06041004, 0x0604101A), (0x0603C98C, 0x0603C98E),
            (0x0603CC60, 0x0603CC64), (0x0603CD30, 0x0603CD34), (0x0603E454, 0x0603E4A4), (0x0604556C, 0x06045594),
            (0x06046678, 0x060466FE))
# What the rest of the game enters or names: the start, and race_syms.NAMES
OUTSIDE = {BASE, *race_syms.NAMES}
# Functions the program stores the address of, for its objects to call: the horse's two
STORED = (0x06040FD4, 0x06040FE4)
# Tables the listing has as instructions, where a pointer leads
MISREAD = (0x06043F70,)
# Code the program writes over with one of two other versions (06045CEC, 06045CF8): it has to stay in one piece
WRITTEN_OVER = ((0x06045CC2, 10), (0x0604680E, 2))


def git(*args):
    return subprocess.run(['git', '-C', ROOT, *args], check=True, capture_output=True).stdout


def shared(name):
    """build/proof/NAME of the main folder: one copy of the memory the tests start from, for every checkout."""
    main = os.path.dirname(os.path.abspath(os.path.join(ROOT, git('rev-parse', '--git-common-dir').decode().strip())))
    return os.path.join(main, 'build', 'proof', name)


def patiently(do, *args):
    """do(*args), again for up to 5 s while Windows refuses it: another test reads or swaps the file just now."""
    for left in range(50, -1, -1):
        try:
            return do(*args)
        except PermissionError:
            if not left:
                raise
            time.sleep(0.1)


def put(path, data):
    """Writes a file of the shared ones in one go: a test that runs in another checkout reads the old one or the new."""
    beside = f'{path}.{os.getpid()}'
    with open(beside, 'wb') as f:
        f.write(data)
    try:
        patiently(os.replace, beside, path)
    except PermissionError:
        os.remove(beside)
        raise


def unzip(path):
    with patiently(open, path, 'rb') as f:
        data = f.read()                         # and closed at once: put can't swap a file that is open
    try:
        return gzip.decompress(data)
    except (EOFError, gzip.BadGzipFile, zlib.error) as e:
        raise ValueError(f'{path} is damaged: {e}') from None


def before():
    """The before's race.bin and labels, built from its commit the first time."""
    path = os.path.join(OUT, 'race.bin')
    if not os.path.exists(path) or hashlib.sha1(open(path, 'rb').read()).hexdigest() != BEFORE_SHA1:
        src = os.path.join(OUT, 'src')
        os.makedirs(src, exist_ok=True)
        tarfile.open(fileobj=io.BytesIO(git('archive', BEFORE_COMMIT, 'src/race', 'tools/build_race.py'))
                     ).extractall(src, filter='data')
        subprocess.run([sys.executable, os.path.join(src, 'tools', 'build_race.py'), '--out', path, '--expect',
                        BEFORE_SHA1, '--tools', SH],
                       check=True, stdout=subprocess.DEVNULL)
    return open(path, 'rb').read(), race_syms.elf_labels(os.path.splitext(path)[0] + '.elf')


def before_labels():
    """The before's addresses under the names race_syms.py has for them now."""
    return {label: at for at, (_, label) in race_syms.NAMES.items()}


def patch_lines():
    """Every change to the race program, as the patches had it: (first, end, bytes, patch)."""
    out = []
    for name in git('ls-tree', '--full-tree', '-r', '--name-only', PATCHES_COMMIT, 'patches/').decode().split('\n'):
        if re.fullmatch(r'patches/\w+\.patch', name):
            for line in git('show', f'{PATCHES_COMMIT}:{name}').decode().split('\n'):
                f = line.split('#', 1)[0].split()
                if len(f) >= 5 and f[0] == 'DAYTONA/RACE.BIN':
                    new = bytes.fromhex(f[4])
                    out.append((int(f[1], 16), int(f[1], 16) + len(new), new, name[8:-6]))
    return sorted(out)


def tables(data):
    """cave_check.py's reader of switch tables, without its trace of the whole program."""
    p = cave_check.Program.__new__(cave_check.Program)
    p.data, p.base, p.end, p.valid = data, BASE, BASE + len(data), cave_check.valid_table()
    p.loads, p.via = collections.defaultdict(set), {}
    return p


class Before:
    """What is code and what is data in the before: cave_check.py's trace, kept beside it."""

    def __init__(self, data):
        kept = os.path.join(OUT, 'code.json')
        roots = [sorted(OUTSIDE), list(STORED)]
        was = json.load(open(kept)) if os.path.exists(kept) else []
        if len(was) == 3 and was[0] == roots:
            _, code, instructions = was
        else:
            traced = cave_check.Program(data, BASE, OUTSIDE)
            more = list(STORED)
            while more:
                traced.walk(more.pop(), lambda to, *_: more.append(to), set())
            code = sorted(traced.code)
            instructions = listed_instructions()
            json.dump((roots, code, instructions), open(kept, 'w'))
        self.code = {x for x in code if not any(lo <= x < hi for lo, hi in TABLES)}
        self.dead = {x for x in instructions if x not in self.code}
        self.ends = sorted(self.code | {lo for lo, _ in LEFTOVER} | set(SPLITS) | {END})

    def is_code(self, p):
        return p in self.code

    def data_end(self, p):
        """Data runs to the next instruction, so a table is held together with whatever data follows it: an
        index past its end finds the same thing."""
        return self.ends[bisect.bisect_right(self.ends, p)]


def listed_instructions():
    """Where the before's source has an instruction, live or not: the assembler's listing."""
    stem = os.path.join(OUT, 'race')
    subprocess.run([SH + 'as', '-big', '-L', f'-aln={stem}.lst', stem + '.s', '-o', stem + '.lst.o'], check=True)
    out = []
    for line in open(stem + '.lst'):
        m = re.match(r'\s*\d+ ([0-9a-f]{4,}) [0-9A-F]{4}\s+[a-z]', line)
        if m:
            out.append(BASE + int(m[1], 16))
    return out


def words(data):
    return struct.unpack(f'>{len(data) // 4}I', data[:len(data) // 4 * 4])


_usual = None


def usual():
    """What prove.py's leftovers() are in the before against itself."""
    global _usual
    if _usual is None:
        _usual = frozenset()
        _usual = frozenset(prove(before()[0], before_labels()).leftovers())
    return _usual


def prove(new, labels, track=False, stop=200, variables=None):
    """A proof of the before against new (a race.bin's bytes and its labels), run to its end. variables: where new has
    them, if not where the before does (variables.Linked)."""
    old, _ = before()
    b = Before(old)
    itself = new == old and labels == before_labels()
    p = Proof(Image(old, BASE, tables(old)), Image(new, BASE, tables(new), variables), b.is_code, LOOKALIKES, b.data_end,
              track=track, max_failures=stop, usual=None if itself else usual())
    p.pointer(BASE, BASE, 'outside')
    for v, (_, label) in race_syms.NAMES.items():
        if label in labels:
            p.pointer(v, labels[label], 'outside')
        else:
            p.fail('outside', f'{label} is gone')
    p.solve()
    for v in sorted(set(p.pointers) & b.dead - set(MISREAD)):
        p.fail('before', f'{v:08X} is pointed at and has instructions, but isn\'t walked: STORED or MISREAD')
    for at, n in WRITTEN_OVER:
        for q in p.pointers.get(at, ()):
            if new[q - BASE:q - BASE + n] != old[at - BASE:at - BASE + n]:
                p.fail(f'{at:08X}/{q:08X}', f'the game writes over these {n} bytes, and they aren\'t the same')
    p.before = b
    return p
