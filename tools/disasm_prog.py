#!/usr/bin/env python3
"""Write one of the game's programs as SH-2 source: a first version of src/<name>, to be worked on by hand.

usage: disasm_prog.py <program file> <name> <out dir> [--patched FILE --patches PATCH ...] [--entry ADDR ...]
                      [--dead ADDR ...] [--not-code ADDR ...] [--not-address ADDR ...] [--names FILE]

  <name> is what the source is called (menu); <out dir>/<name>.s includes the other files, one for
  each function (FUN_<address>.s) or block of data (DAT_<address>.s), in the program's order. Every
  address inside the program is a label, so the code can be moved.
  --patched is the program with the .patch files applied. The source is then that program's, and
  marks where each patch starts.
  --entry names a function only other programs call, --dead one nothing calls that wasn't found, --not-code
  an address in a table that isn't code though it reads as code, --not-address a place in a table that holds
  numbers which happen to read as an address.
  --names has names already known, a line each: <address> <name> <folder> | <what it is or does>. The folder
  is - for variables and labels, and a variable can be outside the program. Without names the files are
  asm/FUN_<address>.s and asm/DAT_<address>.s.

What is code comes from tools/cave_check.py's trace of the program. Code nothing leads to is what reads as
code from start to end (dead_code), and is marked. The rest is data: strings where it reads as text, longs
where it holds addresses, bytes elsewhere. docs/program_maps.md has how well this does on RACE.BIN, whose map
was made by hand, and what to check in its result.
"""
import argparse
import bisect
import collections
import os
import re
import struct
import sys
import textwrap

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import byte_march
import cave_check  # noqa: E402
from cave_check import s8, s12  # noqa: E402

BASE = 0x06028000
UNCACHED = 0x20000000
PLAIN = {0x0008: 'clrt', 0x0009: 'nop', 0x000B: 'rts', 0x0018: 'sett', 0x0019: 'div0u', 0x001B: 'sleep',
         0x0028: 'clrmac', 0x002B: 'rte'}
SPECIAL = {0: 'sr', 1: 'gbr', 2: 'vbr'}
SYSTEM = {0: 'mach', 1: 'macl', 2: 'pr'}
SIZES = 'bwl'
ONE = {0x00: 'shll', 0x01: 'shlr', 0x04: 'rotl', 0x05: 'rotr', 0x08: 'shll2', 0x09: 'shlr2', 0x10: 'dt', 0x11: 'cmp/pz',
       0x15: 'cmp/pl', 0x18: 'shll8', 0x19: 'shlr8', 0x20: 'shal', 0x21: 'shar', 0x24: 'rotcl', 0x25: 'rotcr',
       0x28: 'shll16', 0x29: 'shlr16'}
TWO = {0x2: {7: 'div0s', 8: 'tst', 9: 'and', 10: 'xor', 11: 'or', 12: 'cmp/str', 13: 'xtrct', 14: 'mulu.w', 15: 'muls.w'},
       0x3: {0: 'cmp/eq', 2: 'cmp/hs', 3: 'cmp/ge', 4: 'div1', 5: 'dmulu.l', 6: 'cmp/hi', 7: 'cmp/gt', 8: 'sub',
             10: 'subc', 11: 'subv', 12: 'add', 13: 'dmuls.l', 14: 'addc', 15: 'addv'},
       0x6: {3: 'mov', 7: 'not', 8: 'swap.b', 9: 'swap.w', 10: 'negc', 11: 'neg', 12: 'extu.b', 13: 'extu.w', 14: 'exts.b',
             15: 'exts.w'}}


def number(v):
    return f'#-0x{-v:X}' if v < 0 else f'#0x{v:X}'


def text(w, label):
    """The instruction w as the assembler takes it, or None. label(kind, operand) names what it refers to."""
    n, m, lo, op, hi = w >> 8 & 15, w >> 4 & 15, w & 15, w & 255, w >> 12
    if w in PLAIN:
        return PLAIN[w]
    if hi == 0:
        if op in (0x03, 0x23):
            return f'{"bsrf" if op == 3 else "braf"} r{n}'
        if op == 0x29:
            return f'movt r{n}'
        if lo == 2 and m in SPECIAL:
            return f'stc {SPECIAL[m]}, r{n}'
        if lo == 10 and m in SYSTEM:
            return f'sts {SYSTEM[m]}, r{n}'
        if lo in (4, 5, 6):
            return f'mov.{SIZES[lo - 4]} r{m}, @(r0, r{n})'
        if lo in (12, 13, 14):
            return f'mov.{SIZES[lo - 12]} @(r0, r{m}), r{n}'
        return {7: f'mul.l r{m}, r{n}', 15: f'mac.l @r{m}+, @r{n}+'}.get(lo)
    if hi == 1:
        return f'mov.l r{m}, @({lo * 4}, r{n})'
    if hi == 5:
        return f'mov.l @({lo * 4}, r{m}), r{n}'
    if hi == 2 and lo in (0, 1, 2):
        return f'mov.{SIZES[lo]} r{m}, @r{n}'
    if hi == 2 and lo in (4, 5, 6):
        return f'mov.{SIZES[lo - 4]} r{m}, @-r{n}'
    if hi == 6 and lo in (0, 1, 2):
        return f'mov.{SIZES[lo]} @r{m}, r{n}'
    if hi == 6 and lo in (4, 5, 6):
        return f'mov.{SIZES[lo - 4]} @r{m}+, r{n}'
    if hi in TWO:
        return f'{TWO[hi][lo]} r{m}, r{n}' if lo in TWO[hi] else None
    if hi == 4:
        if op in ONE:
            return f'{ONE[op]} r{n}'
        if op in (0x0B, 0x2B, 0x1B):
            return f'{ {0x0B: "jsr", 0x2B: "jmp", 0x1B: "tas.b"}[op]} @r{n}'
        if lo == 15:
            return f'mac.w @r{m}+, @r{n}+'
        for low, form in ((2, 'sts.l {}, @-r{}'), (6, 'lds.l @r{1}+, {0}'), (10, 'lds r{1}, {0}')):
            if lo == low and m in SYSTEM:
                return form.format(SYSTEM[m], n)
        for low, form in ((3, 'stc.l {}, @-r{}'), (7, 'ldc.l @r{1}+, {0}'), (14, 'ldc r{1}, {0}')):
            if lo == low and m in SPECIAL:
                return form.format(SPECIAL[m], n)
        return None
    if hi == 7:
        return f'add {number(s8(op))}, r{n}'
    if hi == 0xE:
        return f'mov {number(s8(op))}, r{n}'
    if hi == 8:
        if n in (0, 1):
            return f'mov.{SIZES[n]} r0, @({lo << n}, r{m})'
        if n in (4, 5):
            return f'mov.{SIZES[n - 4]} @({lo << n - 4}, r{m}), r0'
        if n == 8:
            return f'cmp/eq {number(s8(op))}, r0'
        name = {9: 'bt', 11: 'bf', 13: 'bt/s', 15: 'bf/s'}.get(n)
        return name and f'{name} {label("branch", s8(op))}'
    if hi in (0xA, 0xB):
        return f'{"bra" if hi == 0xA else "bsr"} {label("branch", s12(w & 0xFFF))}'
    if hi == 9:
        return f'mov.w {label("word", op)}, r{n}'
    if hi == 0xD:
        return f'mov.l {label("long", op)}, r{n}'
    if hi == 0xC:
        if n < 3:
            return f'mov.{SIZES[n]} r0, @({op << n}, gbr)'
        if n in (4, 5, 6):
            return f'mov.{SIZES[n - 4]} @({op << n - 4}, gbr), r0'
        if n == 3:
            return f'trapa #0x{op:X}'
        if n == 7:
            return f'mova {label("long", op)}, r0'
        name = ('tst', 'and', 'xor', 'or')[n & 3]
        return f'{name} #0x{op:X}, r0' if n < 12 else f'{name}.b #0x{op:X}, @(r0, gbr)'
    return None


def read_patch(path, disc_path):
    """A patch's lines for the program and its notes: (addresses, about it, {address: (lines before, comment)})."""
    lines = [x.split('#', 1)[0].split() for x in open(path)]
    starts = [int(w[1], 16) for w in lines if len(w) >= 5 and w[0] == disc_path]
    source = os.path.splitext(path)[0] + '.s'
    mark, source = (';', source) if os.path.exists(source) else ('#', path)
    about, notes, before, at, top = [], {}, [], None, True
    for raw in open(source):
        line, _, comment = raw.rstrip('\n').partition(mark)
        words = line.split()
        if not words:
            if top and raw.startswith(mark):
                about.append(comment.strip())
            else:
                top = False
                before = before + [comment.strip()] if raw.startswith(mark) else []
            continue
        top = False
        if mark == '#' or words[0] in ('.target', '.cave'):
            if mark == '#' and int(words[1], 16) in starts:
                notes[int(words[1], 16)] = before, ''
            before = []
            continue
        if words[0] == '.org':
            at = int(words[1], 16)
            notes[at] = before, ''
            before = []
        elif words[0] == '.align':
            at += -at % int(words[1])
        elif not words[0].endswith(':'):
            if comment or before:
                notes[at] = notes.get(at, ([], ''))[0] + before, comment.strip()
                before = []
            count = line.count(',') + 1
            at += 4 if words[0] == '.long' else count if words[0] == '.byte' else 2
    text = ' '.join(about)
    text = re.sub(r'\s*Assembled\s+into\s+\S+\s+by\s+tools/mkpatch\.py(\s+\S+)?[.;]', '', text) if about else ''
    if text != ' '.join(about):                 # the sentence can run over two lines: wrap that paragraph again
        paragraphs, cur = [], []
        for x in about + ['']:
            if x:
                cur.append(x)
                continue
            t = re.sub(r'\s*Assembled\s+into\s+\S+\s+by\s+tools/mkpatch\.py(\s+[a-z]\S+)?\.', '', ' '.join(cur))
            paragraphs.append(cur if t == ' '.join(cur) else textwrap.wrap(t, 97))
            cur = []
        about = [y for q in paragraphs for y in [*q, '']][:-1]
    return starts, about, notes


def place(text):
    """An address, or a stretch as first-last -> (first, last)."""
    first, _, last = text.partition('-')
    return int(first, 16), int(last or first, 16)


class Places:
    """The addresses in some stretches (first, last)."""
    def __init__(self, stretches):
        self.stretches = [s if isinstance(s, tuple) else (s, s) for s in stretches]

    def __contains__(self, a):
        return any(lo <= a <= hi for lo, hi in self.stretches)


class Trace(cave_check.Program):
    """cave_check.py's trace, told what only looks like code."""

    def __init__(self, data, entries, not_code, dead=()):
        self.not_code = Places(not_code)
        self.dead = set(dead)                   # functions nothing leads to (dead_code)
        self.given = set(entries)               # --entry: other programs call them, however they start
        super().__init__(data, BASE, entries)

    def plausible_entry(self, a):
        return a in self.dead or a in self.given or super().plausible_entry(a)

    def looks_like_code(self, a):
        return a not in self.not_code and super().looks_like_code(a) and not self.looks_like_data(a)

    def looks_like_data(self, a):
        """Starts with an address in the program, or a run of numbers each one more than the last."""
        if a % 4 == 0 and self.inside(a, 8) and all(BASE <= self.long(x) < self.end for x in (a, a + 4)):
            return True
        return any(self.inside(x, 6) and self.word(x) + 2 == self.word(x + 2) + 1 == self.word(x + 4)
                   for x in range(a, a + 8, 2)) or self.odd_stack(a)

    def odd_stack(self, a):
        """A byte or a word pushed or popped before the code first goes elsewhere: the next long would crash."""
        for pc in range(a, min(a + 800, self.end - 1), 2):
            w = self.word(pc)
            if w & 0xF00E == 0x2004 and w >> 8 & 15 == 15 or w & 0xF00E == 0x6004 and w >> 4 & 15 == 15:
                return True
            if cave_check.unconditional(w):
                return False
        return False

    def odd(self, pc, start):
        """An instruction real code doesn't have: r15 used as a number, r0 + r0 as an address, a jump by a register no
        table gives, or what the upper half of an address in the program's memory reads as, twice in a row."""
        w = self.word(pc)
        if w >> 12 in (0x3, 0x6) and w >> 8 & 15 == 15 and w & 0xF00F not in (0x6003, 0x300C, 0x3008):
            return True
        if w >> 8 == 0x7F and w & 3 or w in (0x0004, 0x0005, 0x0006, 0x000C, 0x000D, 0x000E):    # r0 + r0
            return True
        if w & 0xF0FF in (0x0003, 0x0023):
            loads, via = self.loads, self.via           # switch_targets notes what it finds: only looking here
            self.loads, self.via = collections.defaultdict(set), {}
            found = self.switch_targets(pc, start if start <= pc else pc - 60)
            self.loads, self.via = loads, via
            if not found:
                return True
        return pc % 4 == 0 and w >> 8 == 0x06 and self.inside(pc + 4) and self.word(pc + 4) >> 8 == 0x06

    def dead_code(self, a, least=2):
        """Whether what nothing leads to is code at a: every path from it stays in instructions, ends in a jump or
        a return, and loads its constants from where no instruction is."""
        seen, pending, loads, ends = set(), [a], set(), False
        while pending:
            pc = pending.pop()
            while pc not in seen and pc not in self.code:
                if not self.inside(pc, 4) or pc in self.loads or len(seen) > 2000 or pc in self.not_code:
                    return False
                if pc - 2 in self.loads and max(n for _, n in self.loads[pc - 2]) == 4:
                    return False
                w = self.word(pc)
                if not self.valid[w] or text(w, lambda *_: '') is None or self.odd(pc, a):
                    return False
                seen.add(pc)
                k = w >> 12
                if k == 0x9 or k == 0xD or w >> 8 == 0xC7:
                    t = pc + 4 + (w & 0xFF) * 2 if k == 9 else (pc & ~3) + 4 + (w & 0xFF) * 4
                    if not self.inside(t, 4):
                        return False
                    loads |= {t} if k == 9 else {t, t + 2}
                branch = None
                if w >> 8 in (0x89, 0x8B, 0x8D, 0x8F):
                    branch = pc + 4 + s8(w & 0xFF) * 2
                elif k in (0xA, 0xB):
                    branch = pc + 4 + s12(w & 0xFFF) * 2
                if branch is not None:
                    if not self.inside(branch) or branch in self.loads:
                        return False
                    pending.append(branch)
                if cave_check.unconditional(w):
                    slot = self.word(pc + 2)
                    if not self.valid[slot] or cave_check.unconditional(slot) or pc + 2 in self.loads:
                        return False
                    seen.add(pc + 2)
                    ends = True
                    break
                pc += 2
        after_code = a - 2 in self.code
        return (ends or after_code) and len(seen) >= max(least, 2 if after_code else 3) and not loads & (seen | self.code) and not self.looks_like_data(a)


class Listing:
    def __init__(self, data, original, patches, entries, name, not_code=(), names=None, not_address=(), dead=()):
        self.more_dead = dead
        self.not_address = Places(not_address)     # longs that only look like an address
        self.about, self.comments = {}, {}      # the patches' notes: change -> lines, address -> (before, beside)
        self.names = names or {}                # address -> (name, folder, description)
        self.data, self.name = data, name
        self.end = BASE + len(data)
        self.entries = entries
        self.patches = patches                  # address -> patch, at the first byte of each of its lines
        # The original's code says where functions are; a patch can leave part of one with nothing leading to it.
        self.not_code = not_code
        self.p = Trace(original, entries, not_code, dead)
        self.find_dead()
        if data != original:
            self.live = self.add_patched(data, entries)
        else:
            self.live = self.reached
        p = self.p
        self.code = set(p.code)
        self.notes = []
        for a in sorted(self.code):
            if text(p.word(a), lambda *_: '') is None:
                self.code.discard(a)
                self.notes.append(f'{a:08X} {p.word(a):04X} can\'t be written as an instruction')
        self.sizes = {}                         # loaded constant -> its size
        for a, uses in p.loads.items():
            if a not in p.tables and BASE <= a < self.end and a not in self.code:
                self.sizes[a] = max(size for pc, size in uses if pc in p.code) if uses else 2
        self.switches = {}                      # table entry -> (the jump's base, its target)
        for (pc, to), (entry, loader, size) in p.via.items():
            if size == 2 and entry is not None:
                for e, uses in p.loads.items():
                    if (pc, 2) in uses:
                        v = p.word(e)
                        self.switches[e] = pc + 4, pc + 4 + (v - 0x10000 if v & 0x8000 else v)
        self.find_pointers()
        self.name_places()
        self.join_pieces(original)

    def join_pieces(self, original):
        """Put back together what the cuts so far took apart, by the original's stack (tools/byte_march.py): a start
        that takes from the stack what it never put there, or that the function before runs on into, or that is
        reached with that function's frame still on the stack, is the middle of a function."""
        self.piece_of, self.shares = {}, collections.defaultdict(set)
        while True:
            funcs = sorted(self.funcs)
            ends = dict(zip(funcs, [*funcs[1:], self.end]))
            m = byte_march.March(original, [(a, ends[a], 'code', self.label[a]) for a in funcs])
            m.walk_all()
            before = dict(zip(funcs[1:], funcs))
            owner = lambda x: funcs[bisect.bisect_right(funcs, x) - 1]
            join = {ends[a] for a in m.runs if ends[a] in self.funcs}
            for a, to in m.open:
                lo, hi = sorted((a, owner(to)))
                between = [x for x in funcs if lo < x <= hi]
                if BASE <= to < self.end and lo != hi:
                    if any(m.calls[x] for x in between if x != hi):     # a function of its own lies between them
                        if m.calls[owner(to)] or to not in self.funcs:
                            self.shares[a].add(to)
                        else:
                            self.piece_of[owner(to)] = a
                    else:
                        join.update(between)
            for a in m.pops:
                jumpers = {j for x in m.jumps if a <= x < ends[a] for j in m.jumps[x]}
                if m.calls[a] or a not in before:
                    continue
                if jumpers and before[a] not in jumpers and a not in join:
                    self.piece_of.setdefault(a, min(jumpers, key=lambda j: abs(j - a)))
                else:
                    join.add(a)
            # what something calls is a function, whoever runs into it
            join -= {BASE, *self.entries} | {a for a in join if m.calls[a]}
            if not join:
                break
            self.funcs -= join
        self.used = self.find_used(self.entries)

    def add_patched(self, data, entries):
        """Turn the trace of the original into the patched program's: what the patches left of it, and theirs."""
        old, new = self.p, Trace(data, entries, self.not_code, self.more_dead)
        changed = {BASE + i for i in range(len(data)) if data[i] != old.data[i]}
        reached = set(new.code)
        kept = {a for a in old.code if a not in changed and a + 1 not in changed and a not in new.loads
                and not (a - 2 in new.loads and max(size for _, size in new.loads[a - 2]) == 4)}
        new.code |= kept
        for a, uses in old.loads.items():
            if a not in new.code:
                new.loads[a] |= {(pc, size) for pc, size in uses if pc in kept}
        for a in [a for a in new.loads if not new.loads[a]]:
            del new.loads[a]
        for a, uses in old.tables.items():
            if uses & kept:
                new.tables[a] |= uses & kept
        for (pc, to), how in old.via.items():
            if pc in kept:
                new.via.setdefault((pc, to), how)
        for a, how in old.entries.items():
            new.entries.setdefault(a, how)
        self.p = new
        return reached

    def find_dead(self):
        """Functions nothing leads to: what is code by itself where the code or constants before it end."""
        p = self.p
        self.reached = set(p.code)
        found, stage = list(self.more_dead), 0
        for a in found:
            p.entries.setdefault(a, 'dead')
            p.trace([a])
        while stage < 3:                        # the likely places first; one can lead to code where another starts
            more = self.find_dead_once((2, 3, 20)[stage])
            found += more
            stage = 0 if more else stage + 1
        self.dead = found

    def find_dead_once(self, most):
        p, a, last, found = self.p, BASE, max(self.p.code), []
        while a < last:
            if a in p.code:
                a += 2
                continue
            size = max((s for x in (a, a - 2) for _, s in p.loads.get(x, ())), default=0)
            if a in p.loads or size == 4 and a - 2 in p.loads:
                a += 2
                continue
            if a - 2 in p.code and p.word(a) == 0x0009:         # fills up to the next long
                p.code.add(a)
            elif (least := self.least(a)) <= most:
                if not p.dead_code(a, least):
                    a += 2
                    continue
                found.append(a)
                p.entries.setdefault(a, 'dead')
                p.dead.add(a)
                p.trace([a])
            a += 2
        return found

    def least(self, a):
        """How many instructions make code nothing leads to: a few where it saves registers or code or its constants
        end (at most 4 bytes nothing loads come between), many after data, and none in a table of addresses."""
        p = self.p
        known = lambda x: x in p.code or x in p.loads or x - 2 in p.loads
        for x in (a & ~3, (a & ~3) - 4):
            if x >= BASE and not known(x) and p.word(x) >> 8 == 0x06 and not p.word(x + 2) & 1:
                return 10000
        if any(known(x) for x in (a - 2, a - 4, a - 6)):
            return 2
        return 3 if cave_check.prologue(p.word(a)) else 20

    def find_pointers(self):
        """Longs that hold an address in the program: those code loads, and aligned ones in data."""
        p = self.p
        self.pointers = {}
        self.uncached = {}                      # the same, for reading past the cache
        for a in range(BASE, self.end - 3, 4):
            if a in self.code or a + 2 in self.code or a in self.switches or a + 2 in self.switches:
                continue
            if self.sizes.get(a) == 2 or a + 2 in self.sizes:
                continue
            v = p.long(a)
            if a in self.sizes and BASE <= v - UNCACHED < self.end:
                self.uncached[a] = v - UNCACHED
            if not BASE <= v < self.end or a in self.not_address:
                continue
            if a not in self.sizes and v in self.code and v not in p.entries and not any(
                    p.inside(b, 4) and p.long(b) in p.entries and abs(p.long(b) - v) < 0x100 for b in (a - 4, a + 4)):
                continue                        # numbers that happen to be an address inside a function
            if v - 2 in self.code and v & 1 or v & 1 and v in self.code:
                continue
            self.pointers[a] = v

    def name_places(self):
        p = self.p
        funcs = {a for a in p.entries if a in self.code}
        # a function ends where nothing runs on into the next: one that is run into isn't one of its own
        inside = {to for (pc, to), (_, loader, size) in p.via.items() if size == 4 and loader is None
                  and p.word(pc) & 0xF0FF == 0x402B}        # a jump table's
        called = {to for (pc, to) in p.via if p.word(pc) & 0xF0FF in (0x400B, 0x0003)} | {
            pc + 4 + s12(p.word(pc) & 0xFFF) * 2 for pc in self.code if p.word(pc) >> 12 == 0xB}
        sources = {}
        for a, v in self.pointers.items():
            sources.setdefault(v, []).append(a)
        calls = sorted(called)
        for a in funcs - called - inside:       # a jump into the middle: its address is only among that function's
            i = bisect.bisect_right(calls, a)   # constants, or in a table there
            if i and a in sources and not cave_check.prologue(p.word(a)) and p.entries[a] in ('word', 'literal') and all(
                    calls[i - 1] <= x < (calls[i] if i < len(calls) else self.end) and abs(x - a) < 0x200
                    for x in sources[a]) and (p.entries[a] == 'word' or all(self.added_to(x) for x in sources[a])):
                inside.add(a)
        # a few instructions nothing leads to, after a function's end or running into its code, belong to it
        inside |= {a for a in p.dead if a not in called and not cave_check.prologue(p.word(a)) and self.scrap(a)}
        self.funcs = self.split({a for a in funcs if a not in inside and not self.run_into(a)})
        self.label = {a: f'FUN_{a:08X}' for a in {*funcs, *self.funcs} - inside | self.funcs}
        self.label |= {a: name for a, (name, *_) in self.names.items() if BASE <= a < self.end}
        for v in sorted({*self.pointers.values(), *self.uncached.values(), *p.tables}):
            if v not in self.label:
                self.label[v] = f'.L_{v:08X}' if v in self.code else f'DAT_{v:08X}'
        for pc in self.code:
            for v in self.refs(pc):
                if v not in self.label:
                    self.label[v] = f'.L_{v:08X}' if v in self.code else self.constant_label(v)
        for e, (base, to) in self.switches.items():
            self.label.setdefault(to, f'.L_{to:08X}')
        self.bases = {base for base, _ in self.switches.values()}
        self.used = self.find_used(self.entries)

    def added_to(self, constant):
        """Whether the code that loads this address adds to it and jumps there."""
        p = self.p
        for pc, _ in p.loads.get(constant, ()):
            r, after = p.word(pc) >> 8 & 15, [p.word(pc + 2 * i) for i in range(1, 6)]
            if not (any(w & 0xF00F == 0x300C and r in (w >> 8 & 15, w >> 4 & 15) for w in after)
                    and any(w & 0xF0FF == 0x402B for w in after)):
                return False
        return True

    def scrap(self, a):
        n, after_code = 0, a - 2 in self.code
        while a in self.code and a not in self.reached:
            if cave_check.unconditional(self.p.word(a)):
                return n < 2 and after_code
            a, n = a + 2, n + 1
        return n < 4 and after_code

    def run_into(self, a):
        q = a - 2
        if a in self.entries or a in self.reached and q not in self.reached:
            return False                        # what other programs call starts there; what nothing leads to runs into something used
        while q in self.code and self.p.word(q) == 0x0009 and not cave_check.unconditional(self.p.word(q - 2)):
            q -= 2
        return q in self.code and not (q - 2 in self.code and cave_check.unconditional(self.p.word(q - 2)))

    def split(self, funcs):
        """The functions found by calls and addresses, and those only branches lead to: where one ends and what
        follows is entered at its start only, from another function, or by a plain jump and saves registers anew."""
        p = self.p
        near, far = [], []                      # (from, to): conditional and switch branches; bra and bsr
        for pc in self.code:
            w, k = p.word(pc), p.word(pc) >> 12
            if w >> 8 in (0x89, 0x8B, 0x8D, 0x8F):
                near.append((pc, pc + 4 + s8(w & 0xFF) * 2))
            elif k in (0xA, 0xB):
                far.append((pc, pc + 4 + s12(w & 0xFFF) * 2))
        near += [(pc, to) for pc, to in p.via if p.word(pc) & 0xF0FF in (0x0023, 0x402B) and p.via[pc, to][1] is None]
        funcs = set(funcs)
        order = sorted(self.code)
        for a, b in zip(order, order[1:]):
            if b in funcs or p.word(b) == 0x0009 or self.run_into(b):
                continue
            starts = sorted(funcs)
            i = bisect.bisect_right(starts, b)
            begin, end = starts[i - 1], starts[i] if i < len(starts) else self.end
            saves = cave_check.prologue(p.word(b)) and not 0x7F00 <= p.word(b) < 0x7F80
            within = lambda x, lo, hi: lo <= x < hi
            if any(within(pc, begin, b) and (within(to, b, end) and (to > b or (pc, to) in crossing or not saves))
                   or within(pc, b, end) and within(to, begin + 1, b)
                   for crossing in (set(near),) for pc, to in near + far):
                continue
            if b not in self.reached and not saves or b - a == 2 and not (
                    p.word(a) == 0x0009 or cave_check.unconditional(p.word(a - 2))):
                continue
            if saves or any(to == b for _, to in far):
                funcs.add(b)
        return funcs

    def find_used(self, entries):
        """Functions something leads to: by a branch or an address from the program's start on, or an address
        in a table. An address among the constants of a function nothing leads to doesn't count."""
        p, funcs = self.p, sorted(self.funcs)
        owner = lambda a: funcs[max(bisect.bisect_right(funcs, a) - 1, 0)]
        ends = {}                               # where each function's code and constants end
        for a in {*self.code, *self.sizes, *self.switches}:
            ends[owner(a)] = max(ends.get(owner(a), 0), a + self.sizes.get(a, 2))
        to = {f: set() for f in funcs}
        pending = [BASE, *(e for e in entries if e in self.code)]
        for pc in self.code:
            for v in self.refs(pc):
                if v in self.code:
                    to[owner(pc)].add(owner(v))
                if v in self.pointers and self.pointers[v] in self.code:
                    to[owner(pc)].add(owner(self.pointers[v]))
        for e, (base, v) in self.switches.items():
            to[owner(e)].add(owner(v))
        for a, v in self.pointers.items():
            if v in self.code:
                if a >= ends[owner(a)] + 4:
                    pending.append(v)
                else:
                    to[owner(a)].add(owner(v))
        used = set()
        while pending:
            f = owner(pending.pop())
            if f not in used:
                used.add(f)
                pending += to[f]
        return used

    def constant_label(self, a):
        if self.sizes.get(a) != 4:
            return f'.L_wpool_{a:08X}'
        v = self.p.long(a)
        name = self.names[v][0] if v in self.names else self.label.get(v, '.L_')
        return f'.L_pool_{a:08X}' if name.startswith('.L_') else f'.L_{name}_{a:08X}'

    def refs(self, pc):
        out = []
        text(self.p.word(pc), lambda kind, x: out.append(self.target(pc, kind, x)) or '')
        return [v for v in out if BASE <= v < self.end]

    @staticmethod
    def target(pc, kind, x):
        if kind == 'branch':
            return pc + 4 + 2 * x
        return pc + 4 + 2 * x if kind == 'word' else (pc & ~3) + 4 + 4 * x

    def symbol(self, v):
        return self.label.get(v) or f'0x{v:08X}'

    def items(self):
        """(address, lines) of the whole program."""
        p, a, after_long = self.p, BASE, False
        stops = sorted({*self.code, *self.sizes, *self.pointers, *self.label, *self.switches, *self.patches, *self.bases,
                        *self.comments, self.end})
        while a < self.end:
            out, size, long = [], 1, False
            if a in self.patches:
                out.append(f'    /* == Ultimate: {self.patches[a]} == */')
            before, beside = self.comments.get(a, ([], ''))
            out += [f'    /* {x} */' for x in before]
            if a in self.bases:
                out.append(f'.L_base_{a:08X}:')
            nxt = stops[bisect.bisect_right(stops, a)]
            if a in self.code:
                size = 2
                body = ['    ' + text(p.word(a), lambda kind, x: self.symbol(self.target(a, kind, x)))]
            elif a in self.switches:
                size, (base, to) = 2, self.switches[a]
                body = [f'    .2byte {self.symbol(to)} - .L_base_{base:08X}']
            elif a in self.pointers and nxt >= a + 4:
                size, long = 4, True
                body = [f'    .4byte {self.symbol(self.pointers[a])}']
            elif a in self.uncached and nxt >= a + 4:
                size, long = 4, True
                body = [f'    .4byte {self.symbol(self.uncached[a])} + 0x{UNCACHED:08X}']
            elif self.sizes.get(a) == 4 and nxt >= a + 4:
                size, long = 4, True
                v = p.long(a)
                body = [f'    .4byte {self.names[v][0] if v in self.names else f"0x{v:08X}"}']
            elif self.sizes.get(a) == 2 or a & 1 == 0 and nxt == a + 2:
                size = 2
                body = [f'    .2byte 0x{p.word(a):04X}']
            else:
                size, body = self.data_run(a, nxt)
            if a in p.tables or long and not after_long:
                out.insert(0, '    .balign 4')
            after_long = long
            if a in self.names and a not in self.funcs:         # an entry inside a function, or data with a name
                about = textwrap.wrap(self.names[a][2], 94)
                out += [f'    {"/*" if i == 0 else " *"} {x}{" */" if i == len(about) - 1 else ""}'
                        for i, x in enumerate(about)] + [f'    .global {self.label[a]}']
            if a in self.label:
                out.append(self.label[a] + ':')
            if beside:
                body = [f'{body[0]}  /* {beside} */', *body[1:]]
            yield a, out, body, size
            a += size

    def data_run(self, a, nxt):
        """Data with nothing known in it: strings, or bytes 16 to a line."""
        raw = self.data[a - BASE:nxt - BASE]
        lines, i = [], 0
        while i < len(raw):
            j = i
            while j < len(raw) and (32 <= raw[j] < 127):
                j += 1
            if j - i >= 4 and (j == len(raw) or raw[j] == 0):
                s = raw[i:j].decode().replace('\\', '\\\\').replace('"', '\\"')
                k = j
                if j < len(raw):
                    lines.append(f'    .asciz "{s}"')
                    k += 1
                else:
                    lines.append(f'    .ascii "{s}"')
                i = k
                continue
            k = min(i + 16, len(raw))
            for t in range(i + 1, k):            # stop where a string starts
                e = t
                while e < len(raw) and 32 <= raw[e] < 127:
                    e += 1
                if e - t >= 6 and e < len(raw) and raw[e] == 0:
                    k = t
                    break
            row = raw[i:k]
            if len(row) == 16 and not any(row):
                while k + 16 <= len(raw) and not any(raw[k:k + 16]):
                    k += 16
                if k - i > 16:
                    lines.append(f'    .space {k - i}')
                    i = k
                    continue
            lines.append('    .byte ' + ', '.join(f'0x{x:02X}' for x in row))
            i = k
        return len(raw), lines

    def write(self, out):
        os.makedirs(out, exist_ok=True)
        items = list(self.items())
        starts = self.file_starts(items)
        files, cur = [], None
        for a, head, body, size in items:
            if cur is None or a in starts:
                label = self.label.get(a) or f'DAT_{a:08X}'
                if a not in self.label:
                    head = head + [label + ':']
                cur = [label, a, a, []]
                files.append(cur)
                cur[3].append(f'    .global {label}')
            for change in [self.patches[a]] if a in self.patches else ():
                if self.about.get(change):
                    cur[3].insert(0, '\n'.join(['', f'/* Ultimate, {change}:',
                                                *((' * ' + x).rstrip() for x in self.about.pop(change)), ' */', '']))
            cur[2] = a + size
            cur[3] += head + body
        outside = sorted(a for a in self.names if not BASE <= a < self.end)
        paths = []
        for label, a, end, lines in files:
            _, folder, about = self.names.get(a, (label, 'asm', ''))
            first = f'/* {label}: CCE\'s {a:08X}-{end - 1:08X}' + ('' if a in self.funcs else ', data')
            if a in self.piece_of:
                about = (about + ' ' if about else '') + f'Not a function: a piece of {self.label[self.piece_of[a]]}.'
            if self.shares.get(a):
                about = (about + ' ' if about else '') + 'It goes on, its registers still on the stack, in ' + ' and '.join(
                    f'{self.label[max(x for x in self.funcs if x <= to)]} at {to:08X}' for to in sorted(self.shares[a])) + '.'
            if a in self.funcs and a not in self.used and not label.startswith('unused_'):
                about = (about + ' ' if about else '') + 'Nothing in the program leads here.'
            first = '\n'.join([first, *(' * ' + x for x in textwrap.wrap(about, 97))]) + ' */'
            paths.append(label + '.s' if folder == '-' else f'{folder}/{label}.s')
            os.makedirs(os.path.dirname(os.path.join(out, paths[-1])), exist_ok=True)
            with open(os.path.join(out, paths[-1]), 'w', newline='\n') as f:
                f.write(re.sub('\n{3,}', '\n\n', '\n'.join([first, *lines])) + '\n')
        with open(os.path.join(out, self.name + '.s'), 'w', newline='\n') as f:
            f.write(f'/* The {self.name} program, its files in order. */\n')
            if outside:
                f.write(f'    .include "src/{self.name}/names.s"\n')
            f.write('    .text\n')
            for path in paths:
                f.write(f'    .include "src/{self.name}/{path}"\n')
            f.write('    .global program_end\nprogram_end:\n')
        if outside:
            with open(os.path.join(out, 'names.s'), 'w', newline='\n') as f:
                f.write(f'/* Names for the {self.name} program\'s variables outside it. */\n')
                for a in outside:
                    name, _, about = self.names[a]
                    f.write(f'    .set {name}, 0x{a:08X}' + (f'  /* {about} */' if about else '') + '\n')
        return files

    def file_starts(self, items):
        """Functions, the data behind the constants of the last one, and big blocks of data in pieces."""
        starts, last_code_use = set(self.funcs), 0
        used = {*self.sizes, *self.switches}
        funcs = sorted(self.funcs)
        for i, f in enumerate(funcs):
            end = funcs[i + 1] if i + 1 < len(funcs) else self.end
            tail = max((x for x in range(f, end, 2) if x in self.code or x in used), default=f)
            tail += self.sizes.get(tail, 2)
            begin = tail
            for a, *_ in items[bisect.bisect_left([x[0] for x in items], tail):]:
                if a >= end:
                    break
                if a in self.label and self.label[a].startswith('DAT_') and (
                        a - begin >= 0x1000 or begin == tail and end - a >= 16):
                    starts.add(a)
                    begin = a
        return starts


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('program')
    ap.add_argument('name')
    ap.add_argument('out')
    ap.add_argument('--patched')
    ap.add_argument('--patches', nargs='*', default=[])
    ap.add_argument('--entry', nargs='*', default=[], type=lambda x: int(x, 16))
    ap.add_argument('--dead', nargs='*', default=[], type=lambda x: int(x, 16))
    ap.add_argument('--not-code', nargs='*', default=[], type=place, help='an address, or first-last')
    ap.add_argument('--not-address', nargs='*', default=[], type=place, help='an address, or first-last')
    ap.add_argument('--names')
    ap.add_argument('--base', type=lambda x: int(x, 16), default=BASE, help='where the program runs (06028000)')
    a = ap.parse_args()
    globals()['BASE'] = byte_march.BASE = a.base
    names = {}
    for line in open(a.names) if a.names else ():
        what, _, about = line.partition('|')
        if what.strip():
            at, name, folder = what.split()
            names[int(at, 16)] = name, folder, about.strip()
    original = open(a.program, 'rb').read()
    data = open(a.patched, 'rb').read() if a.patched else original
    path = 'DAYTONA/' + os.path.basename(a.program)
    marks, about, notes = {}, {}, {}
    for f in a.patches:
        starts, text, comments = read_patch(f, path)
        change = os.path.splitext(os.path.basename(f))[0]
        marks |= {at: change for at in starts}
        if starts:
            about[change] = text
            notes |= {at: c for at, c in comments.items() if BASE <= at < BASE + len(data)}
    listing = Listing(data, original, marks, a.entry, a.name, a.not_code, names, a.not_address, a.dead)
    listing.about, listing.comments = about, notes
    files = listing.write(a.out)
    print(f'{len(files)} files; {len(listing.funcs)} functions, {len(listing.used)} in use; {len(listing.live)} instructions reached, {len(listing.code) - len(listing.live)} not; '
          f'{len(listing.pointers)} addresses in the program; functions nothing leads to: '
          + (' '.join(f'{x:08X}' for x in listing.dead) or 'none'))
    for n in listing.notes:
        print(n)


if __name__ == '__main__':
    main()
