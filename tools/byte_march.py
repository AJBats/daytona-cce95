#!/usr/bin/env python3
"""March through a program from its first byte to its last and account for every one.

usage: byte_march.py <CCE's program .bin> <src folder> [--list]

The source's files say where each function and block of data starts and ends (their first line,
"/* name: CCE's 06028000-0602858F"). This checks that map against the program's bytes. It shares no code
with tools/disasm_prog.py, which made the map, and takes nothing from it but the boundaries.

  march       the blocks follow each other from the first byte to the last, none missing, none twice
  bytes       each byte of a function is an instruction its own start leads to, a constant or jump table
              those instructions read, or filler that aligns what follows. What nothing leads to is listed: with
              what it is if its bytes or an address in the program tell (whole code, a table, a text), else as left over.
  starts      a function starts where the block before it ends, and is called, named by an address, or called by
              nobody (listed apart). A start that only a branch reaches is listed: it may be the middle of another.
  crossings   no branch goes into the middle of another function
  stack       every way through a function gives back what it took from the stack, and puts r8-r14 back from
              where it saved them. The middle of a function that has a frame cannot pass this.
  borrowed    a function without a frame that uses r8-r14 before it sets them is listed: it may be the middle
              of another function that has no frame to give it away.
"""
import argparse
import bisect
import glob
import os
import re
import struct
import sys
from collections import defaultdict

BASE = 0x06028000
SAVED = range(8, 15)


def s8(v):
    return v - 256 if v & 0x80 else v


def s12(v):
    return v - 4096 if v & 0x800 else v


class Op:
    """What an instruction does to the flow, the stack and the constants; None where it does nothing."""
    __slots__ = ('kind', 'target', 'delay', 'lit', 'size', 'reg', 'reads', 'writes')

    def __init__(self):
        self.kind = self.target = self.lit = self.reg = None
        self.delay, self.size = False, 0
        self.reads, self.writes = (), ()


def regs(w):
    """(registers read, registers written) of the instruction w, r15's own changes included."""
    n, m, hi, lo = w >> 8 & 15, w >> 4 & 15, w >> 12, w & 15
    if hi == 0:
        if lo in (4, 5, 6):
            return (0, n, m), ()
        if lo == 7:
            return (n, m), ()
        if lo in (0xC, 0xD, 0xE):
            return (0, m), (n,)
        if lo == 0xF:
            return (n, m), (n, m)
        if lo == 3:
            return (n,), ()
        if lo in (2, 0xA) or w & 0xFF == 0x29:
            return (), (n,)
        return (), ()
    if hi == 1:
        return (n, m), ()
    if hi == 2:
        return ((n, m), (n,)) if lo in (4, 5, 6, 9, 0xA, 0xB, 0xD) else ((n, m), ())
    if hi == 3:
        return ((n, m), (n,)) if lo in (4, 8, 0xA, 0xB, 0xC, 0xE, 0xF) else ((n, m), ())
    if hi == 4:
        if lo == 0xF:
            return (n, m), (n, m)
        low = w & 0xFF
        if low in (0x0B, 0x2B, 0x11, 0x15, 0x0A, 0x1A, 0x2A, 0x0E, 0x1E, 0x2E, 0x1B):
            return (n,), ()
        return (n,), (n,)
    if hi == 5:
        return (m,), (n,)
    if hi == 6:
        return ((m,), (n, m)) if lo in (4, 5, 6) else ((m,), (n,))
    if hi == 7:
        return (n,), (n,)
    if hi == 8:
        sub = n
        if sub in (0, 1):
            return (0, m), ()
        if sub in (4, 5):
            return (m,), (0,)
        return ((0,), ()) if sub == 8 else ((), ())
    if hi in (9, 0xD, 0xE):
        return (), (n,)
    if hi == 0xC:
        if n in (4, 5, 6, 7):
            return (), (0,)
        if n in (9, 0xA, 0xB):
            return (0,), (0,)
        if n in (0, 1, 2, 8, 0xC, 0xD, 0xE, 0xF):
            return (0,), ()
    return (), ()


VALID0 = {0x0008, 0x0009, 0x000B, 0x0018, 0x0019, 0x001B, 0x0028, 0x002B}


def valid(w):
    n, m, hi, lo = w >> 8 & 15, w >> 4 & 15, w >> 12, w & 15
    if hi == 0:
        return w in VALID0 or lo in (4, 5, 6, 7, 0xC, 0xD, 0xE, 0xF) or w & 0xFF in (
            0x02, 0x12, 0x22, 0x03, 0x23, 0x0A, 0x1A, 0x2A, 0x29)
    if hi == 2:
        return lo != 3
    if hi == 3:
        return lo not in (1, 9)
    if hi == 4:
        return lo == 0xF or w & 0xFF in (
            0x00, 0x10, 0x20, 0x01, 0x11, 0x21, 0x02, 0x12, 0x22, 0x03, 0x13, 0x23, 0x04, 0x24, 0x05, 0x15, 0x25,
            0x06, 0x16, 0x26, 0x07, 0x17, 0x27, 0x08, 0x18, 0x28, 0x09, 0x19, 0x29, 0x0A, 0x1A, 0x2A, 0x0B, 0x1B,
            0x2B, 0x0E, 0x1E, 0x2E)
    if hi == 8:
        return n in (0, 1, 4, 5, 8, 9, 0xB, 0xD, 0xF)
    return hi != 0xF


def decode(at, w):
    op, hi, n, low = Op(), w >> 12, w >> 8 & 15, w & 0xFF
    op.reads, op.writes = regs(w)
    if hi == 8 and n in (9, 0xB, 0xD, 0xF):
        op.kind, op.target, op.delay = 'if', at + 4 + 2 * s8(low), n >= 0xD
    elif hi in (0xA, 0xB):
        op.kind, op.target, op.delay = 'goto' if hi == 0xA else 'call', at + 4 + 2 * s12(w & 0xFFF), True
    elif w == 0x000B or w == 0x002B:
        op.kind, op.delay = 'return', True
    elif hi == 0 and low in (0x23, 0x03):
        op.kind, op.reg, op.delay = 'goto far' if low == 0x23 else 'call far', n, True
    elif hi == 4 and low in (0x2B, 0x0B):
        op.kind, op.reg, op.delay = 'goto reg' if low == 0x2B else 'call reg', n, True
    elif hi == 9:
        op.lit, op.size, op.reg = at + 4 + 2 * low, 2, n
    elif hi == 0xD:
        op.lit, op.size, op.reg = (at & ~3) + 4 + 4 * low, 4, n
    elif hi == 0xC and n == 7:
        op.lit, op.size, op.reg = (at & ~3) + 4 + 4 * low, 0, 0
    return op


def stack_effect(w):
    """(bytes, 'push' or 'pop', what) of the instructions that move r15 by themselves."""
    n, m, hi, lo, low = w >> 8 & 15, w >> 4 & 15, w >> 12, w & 15, w & 0xFF
    if hi == 2 and n == 15 and lo in (4, 5, 6):
        return -(1 << lo - 4), 'push', m if lo == 6 else None
    if hi == 6 and m == 15 and lo in (4, 5, 6):
        return 1 << lo - 4, 'pop', n if lo == 6 else None
    if hi == 4 and n == 15 and low in (0x02, 0x12, 0x22, 0x03, 0x13, 0x23):
        return -4, 'push', {0x02: 'mach', 0x12: 'macl', 0x22: 'pr', 0x03: 'sr', 0x13: 'gbr', 0x23: 'vbr'}[low]
    if hi == 4 and n == 15 and low in (0x06, 0x16, 0x26, 0x07, 0x17, 0x27):
        return 4, 'pop', {0x06: 'mach', 0x16: 'macl', 0x26: 'pr', 0x07: 'sr', 0x17: 'gbr', 0x27: 'vbr'}[low]
    if hi == 7 and n == 15:
        return s8(low), 'add', None
    if lo == 15 and hi in (0, 4) and 15 in (n, m):          # mac.l, mac.w take their numbers off the stack
        return (4 if hi == 0 else 2) * ((n == 15) + (m == 15)), 'add', None
    return None


class State:
    """What is known on the way through a function: r15 - its value at the start, what each stack long holds,
    constants in registers, which of r8-r14 still hold the caller's value."""
    __slots__ = ('sp', 'mem', 'const', 'own', 'inside', 'loaded')

    def __init__(self, sp=0, mem=(), const=(), own=(), inside=(), loaded=()):
        self.sp, self.mem, self.const, self.own = sp, dict(mem), dict(const), dict(own)
        self.inside = dict(inside)      # register -> the constant it is an unknown way past
        self.loaded = dict(loaded)      # register -> (the table it was loaded from, the entry's size)

    def copy(self):
        return State(self.sp, self.mem, self.const, self.own, self.inside, self.loaded)

    def key(self):
        return self.sp, tuple(sorted(self.own.items(), key=str))


class March:
    def __init__(self, data, blocks):
        self.data, self.blocks = data, blocks
        self.end = BASE + len(data)
        self.starts = {b[0]: b for b in blocks}
        self.use = {}                   # address of each byte -> what it is
        self.calls = defaultdict(set)   # address -> the functions that call it
        self.jumps = defaultdict(set)   # address -> the functions that go to it for good
        self.named = defaultdict(set)   # address -> where a long holds it
        self.notes = defaultdict(list)
        self.open = set()               # (function, address): it goes there for good with its frame still on the stack
        self.pops = set()               # functions that take what their caller left on the stack
        self.runs = set()               # functions that run on into the next block
        self.order = [b[0] for b in blocks]
        self.elsewhere = []             # (entry, function, target): a jump table's way into another function
        self.pointed = set()            # where a mova in the code points
        for s, e, k, _ in blocks:
            for at in range(s, e - 1, 2) if k == 'code' else ():
                w = self.u16(at)
                if w >> 8 == 0xC7:
                    self.pointed.add((at & ~3) + 4 + 4 * (w & 0xFF))
        self.outside = defaultdict(set)  # address outside the program -> the functions that call it
        self.odd = set()                # bytes explained by what they look like, not by what leads to them
        self.tables = {}                # jump table -> (entries, function, base)

    def u16(self, at):
        return struct.unpack_from('>H', self.data, at - BASE)[0]

    def u32(self, at):
        return struct.unpack_from('>I', self.data, at - BASE)[0]

    def inside(self, at):
        return BASE <= at < self.end

    def note(self, what, f, text):
        if (f, text) not in self.notes[what]:
            self.notes[what].append((f, text))

    def mark(self, at, n, what, f):
        for a in range(at, at + n):
            if not self.inside(a):
                self.note('bytes', f, f'{what} at {at:08X} is outside the program')
                return
            old = self.use.get(a)
            if old and old[0] != what and not (what == 'constant' and old[0] == 'jump table'):
                self.note('bytes', f, f'{a:08X} is {what} here and {old[0]} for {old[1]:08X}')
            self.use.setdefault(a, (what, f))

    def step(self, f, st, at, w, op):
        """The state after the instruction at at."""
        eff = stack_effect(w)
        hi, n, m, lo = w >> 12, w >> 8 & 15, w >> 4 & 15, w & 15
        for r in op.reads:
            if r in SAVED and st.own.get(r) == 'caller' and not (eff and eff[1] == 'push'):
                self.note('borrowed', f, f'{at:08X} reads r{r}')
        if eff:
            size, kind, what = eff
            if kind == 'pop':
                have = st.mem.pop(st.sp, None)
                if st.sp >= 0:
                    self.pops.add(f)
                    self.note('stack', f, f'{at:08X} takes what the caller left on the stack')
                if what in SAVED:
                    st.own[what] = 'caller' if have == ('saved', what) else 'own'
                elif what == 'pr':
                    st.own['pr'] = 'caller' if have == ('saved', 'pr') else 'own'
                if isinstance(what, int):
                    st.const.pop(what, None)
                st.sp += size
            else:
                st.sp += size
                if kind == 'push':
                    st.mem[st.sp] = ('saved', what) if st.own.get(what) == 'caller' else None
            return
        writes = op.writes
        loaded = passed = byte = None
        if hi == 0 and lo in (0xD, 0xE):            # mov.w, mov.l @(r0,rm),rn
            loaded = next((st.const[r] for r in (0, m) if self.inside(st.const.get(r, 0) & 0x1FFFFFFF)), None)
        elif hi == 6 and lo in (1, 2):              # mov.w, mov.l @rm,rn
            loaded = st.inside.get(m)
            if loaded is None and lo == 2 and m in st.const:
                loaded = st.const[m]
        elif hi == 6 and lo == 0:                   # mov.b @rm,rn
            loaded = st.inside.get(m)
        elif hi == 3 and lo == 0xC and n != 15:     # add rm,rn
            passed = st.const.get(n, st.const.get(m))
            byte = next((st.loaded[x] for x in (n, m) if x in st.loaded and st.loaded[x][1] == 1), None)
        for r in writes:
            st.loaded.pop(r, None)
            st.inside.pop(r, None)
        if loaded is not None:
            st.loaded[n] = loaded, 1 if (hi, lo) == (6, 0) else 2 if lo in (0xD, 1) else 4
        if passed is not None and self.inside(passed & 0x1FFFFFFF):
            st.inside[n] = passed
            if byte:                                # an address, and a byte from a table on top of it
                st.loaded[n] = byte[0], 1, passed
        if op.lit is not None:
            if op.size == 0:
                st.const[0] = op.lit
            elif self.inside(op.lit):
                v = struct.unpack('>h', self.data[op.lit - BASE:op.lit - BASE + 2])[0] if op.size == 2 else self.u32(op.lit)
                if op.size == 4 and v >= 0xF0000000:
                    v -= 1 << 32
                st.const[op.reg] = v
        elif hi == 0xE:
            st.const[n] = s8(w & 0xFF)
        elif hi == 6 and lo == 3:
            if n == 15:
                self.note('stack', f, f'{at:08X} sets r15 from r{m}')
            if m in st.const:
                st.const[n] = st.const[m]
            else:
                st.const.pop(n, None)
        elif hi == 7 and n in st.const:
            st.const[n] += s8(w & 0xFF)
        elif hi == 3 and lo in (8, 0xC) and n == 15:
            if m in st.const:
                st.sp += st.const[m] if lo == 0xC else -st.const[m]
            else:
                self.note('stack', f, f'{at:08X} moves r15 by an unknown amount')
        else:
            for r in writes:
                st.const.pop(r, None)
        for r in writes:
            if r in SAVED:
                st.own[r] = 'own'
        if w & 0xF0FF == 0x402A:
            st.own['pr'] = 'own'

    def table_targets(self, f, base, table):
        """Where a jump through a table leads: words that count from base, or longs that are addresses."""
        t, size = table[0] & 0x1FFFFFFF, table[1]
        if size == 1 or not self.inside(t):
            return []
        lo, hi = self.starts[f][:2]
        out, first, start = [], self.end, t
        while t < first and t + size <= self.end:
            if self.use.get(t, (None,))[0] in ('constant', 'code') or t > start and t in self.pointed:
                break
            if size == 2:
                v = self.u16(t)
                to = base + (v - 0x10000 if v & 0x8000 else v)
            else:
                to = self.u32(t) & 0x1FFFFFFF
            if size == 2 and abs(to - base) >= 0x1000 or to & 1 or not (self.inside(to) and self.kind(to) == 'code' and valid(self.u16(to))):
                break
            if size == 2 and not (lo <= to < hi or to in self.starts):
                self.elsewhere.append((t, f, to))
            out.append(to)
            if to > t:
                first = min(first, to)
            t += size
        self.tables[start] = out, f, base
        self.mark(start, size * len(out), 'jump table', f)
        return out

    def byte_targets(self, f, base, at):
        """Where a jump to base and a byte of the table around at leads. The table has no start of its own in the
        code, which counts from somewhere in it: it goes as far each way as its bytes lead into the function base is in."""
        lo, hi = self.blocks[bisect.bisect_right(self.order, base) - 1][:2]
        good = lambda x: (self.inside(x) and self.use.get(x, ('jump table',))[0] == 'jump table' and lo <= base + s8(self.data[x - BASE]) < hi
                          and not s8(self.data[x - BASE]) & 1 and valid(self.u16(base + s8(self.data[x - BASE]))))
        a = z = at
        while good(z) and (z == at or z not in self.starts):
            z += 1
        while good(a - 1) and a not in self.starts:
            a -= 1
        if a < z:
            out = sorted({base + s8(self.data[x - BASE]) for x in range(a, z)})
            self.tables[at] = out, f, base
            self.mark(a, z - a, 'jump table', f)
        return self.tables[at][0] if at in self.tables else []

    def kind(self, at):
        i = bisect.bisect_right(self.order, at) - 1
        return self.blocks[i][2]

    def walk_all(self):
        """Every function from its start, and from every place in its middle that something calls."""
        for b in self.blocks:
            if b[2] == 'code':
                self.walk(b[0])
        done = set()
        while True:
            more = {a for a in self.calls if a not in self.starts and self.inside(a)} - done
            if not more:
                break
            for a in sorted(more):
                done.add(a)
                self.walk(self.blocks[bisect.bisect_right(self.order, a) - 1][0], a)
        self.entries = done

    def walk(self, f, entry=None):
        """Everything the function that starts at f leads to, from there or from an entry inside it. A branch into
        another function is followed with the stack as it is, unless it is at its start with nothing left on it."""
        lo, hi, _, name = self.starts[f]
        first = State(own={**{r: 'caller' for r in SAVED}, 'pr': 'caller'})
        todo, seen = [(f if entry is None else entry, first)], defaultdict(set)
        while todo:
            at, st = todo.pop()
            before_at = self.end
            while True:
                if at == hi and before_at < at:
                    self.runs.add(f)
                    self.note('runs on', f, f'runs on past its end into {at:08X}')
                before_at = at
                if not self.inside(at):
                    break
                if st.key() in seen[at]:
                    break
                others = {k[0] for k in seen[at]} - {st.sp}
                if others and st.sp not in {k[0] for k in seen[at]}:
                    self.note('stack', f, f'{at:08X} is reached with the stack at {st.sp} and at '
                                          f'{sorted(others)}')
                    if len(others) > 1:
                        break
                seen[at].add(st.key())
                w = self.u16(at)
                if not valid(w):
                    self.note('bytes', f, f'{at:08X} holds {w:04X}, which is no instruction')
                    break
                self.mark(at, 2, 'code', f)
                op = decode(at, w)
                if op.lit is not None and op.size:
                    self.mark(op.lit, op.size, 'constant', f)
                table = st.loaded.get(op.reg) if op.reg is not None else None
                before = st.const.get(op.reg) if op.reg is not None else None
                self.step(f, st, at, w, op)
                if op.delay:                        # the instruction after runs before the jump
                    w2 = self.u16(at + 2)
                    op2 = decode(at + 2, w2)
                    self.mark(at + 2, 2, 'code', f)
                    seen[at + 2].add(st.key())
                    if op2.kind:
                        self.note('bytes', f, f'{at + 2:08X}: a jump right after a jump')
                    if op2.lit is not None and op2.size:
                        self.mark(op2.lit, op2.size, 'constant', f)
                    after = st.copy() if op.kind == 'if' else st
                    self.step(f, after, at + 2, w2, op2)
                    st = after
                k = op.kind
                nxt = at + (4 if op.delay else 2)
                if k == 'return':
                    self.leave(f, at, st, 'returns')
                    break
                if k == 'if' or k == 'goto':
                    self.go(f, at, st, [op.target], todo)
                    if k == 'goto':
                        break
                elif k == 'call':
                    self.calls[op.target].add(f)
                    if op.target not in self.starts:
                        self.note('crossings', f, f'{at:08X} calls {op.target:08X}, inside {self.owner(op.target)}')
                    self.clobber(st)
                elif k in ('call reg', 'call far'):
                    if before is not None:
                        to = (before if k == 'call reg' else at + 4 + before) & 0x1FFFFFFF
                        if self.inside(to):
                            self.calls[to].add(f)
                            if to not in self.starts:
                                self.note('crossings', f, f'{at:08X} calls {to:08X}, inside {self.owner(to)}')
                        else:
                            self.outside[to].add(f)
                    elif table and table[1] == 4 and not self.inside(table[0] & 0x1FFFFFFF):
                        self.note('by a variable', f, f'{at:08X} calls what the long at {table[0]:08X} says')
                    elif table and table[1] > 1:
                        for to in self.table_targets(f, at + 4 if k == 'call far' else 0, table):
                            self.calls[to].add(f)
                            if to not in self.starts:
                                self.note('crossings', f, f'{at:08X} calls {to:08X}, inside {self.owner(to)}')
                    elif k == 'call far':
                        self.note('indirect', f, f'{at:08X} calls by a distance the check cannot tell')
                    self.clobber(st)
                elif k == 'goto reg':
                    if before is not None:
                        to = before & 0x1FFFFFFF
                        self.go(f, at, st, [to], todo)
                    elif table and table[1] == 1 and len(table) == 3 and self.byte_targets(f, table[2], table[0]):
                        self.go(f, at, st, self.tables[table[0]][0], todo)
                    elif table and table[1] == 4 and not self.inside(table[0] & 0x1FFFFFFF):
                        self.note('by a variable', f, f'{at:08X} goes where the long at {table[0]:08X} says')
                        self.leave(f, at, st, 'goes there')
                    elif table and table[1] == 4 and self.table_targets(f, 0, table):
                        self.go(f, at, st, self.tables[table[0] & 0x1FFFFFFF][0], todo)
                    else:
                        self.note('indirect', f, f'{at:08X} goes where a register says (stack at {st.sp})')
                    break
                elif k == 'goto far':
                    targets = [at + 4 + before] if before is not None else table and self.table_targets(f, at + 4, table)
                    if not targets:
                        self.note('indirect', f, f'{at:08X} goes by a distance the check cannot tell')
                    self.go(f, at, st, targets or [], todo)
                    break
                at = nxt

    def explain(self, s, e, name):
        """What the bytes at s, up to e, in the function called name are, when nothing in the march led to them:
        (what they are, how many of them), or None. Code is only called code if it reads as whole instructions from
        its first byte to a return or a jump, with every branch in it going to code; the walk then marks its bytes."""
        body = self.data[s - BASE:e - BASE]
        before = self.use.get(s - 1, (None,))[0]
        if len(body) >= 8 and all(32 <= c < 127 for c in body.rstrip(b'\0')):
            return 'text', len(body)
        if s & 3 == 2 and self.u16(s) in (0, 9, 0xFFFF):        # up to where a long can stand
            return 'filler', 2
        end = self.reads_as_code(s, e)
        if end:
            taken = {s} & (self.pointed | set(self.named))
            return 'code whose address is taken' if taken else 'code nothing reaches', min(end, e) - s
        for how, places in ('points to', self.pointed), ('names', self.named):
            if s in places:
                stops = [x for x in places if s < x < e]
                return f'table its code {how}', min([e, *stops]) - s
        if e - s <= 4 and set(body) in ({0}, {255}, {0, 9}, {0, 255}):
            return 'filler', e - s
        if e in self.pointed or any(s < x < e for x in self.named):
            return 'front of a table its code points into', e - s
        if e - s <= 4 and (before in ('constant', 'filler') or s - 1 in self.odd):
            return 'constant nothing loads', e - s
        return None

    def reads_as_code(self, s, e):
        """Where the code that starts at s ends, if it is code."""
        at, known = s, lambda x: self.use.get(x, ('free',))[0]
        while at < self.end:
            if at >= e:                             # it runs on into code
                return e if known(at).startswith('code') else None
            w = self.u16(at)
            if not valid(w):
                return None
            op = decode(at, w)
            if op.lit is not None and op.size and (not self.inside(op.lit) or known(op.lit) == 'code'):
                return None
            if op.target is not None and not (self.inside(op.target) and self.kind(op.target) == 'code'
                                              and valid(self.u16(op.target)) and known(op.target) in ('code', 'free', 'code nothing reaches', 'code whose address is taken')):
                return None
            at += 4 if op.delay else 2
            if op.delay and not valid(self.u16(at - 2)):
                return None
            if op.kind in ('return', 'goto', 'goto reg', 'goto far'):
                return at
        return None

    def clobber(self, st):
        for r in range(8):
            st.const.pop(r, None)
            st.loaded.pop(r, None)
            st.inside.pop(r, None)

    def go(self, f, at, st, targets, todo):
        """The branch at at leads to these."""
        lo, hi = self.starts[f][:2]
        for to in dict.fromkeys(targets):
            if lo <= to < hi:
                todo.append((to, st.copy()))
                continue
            if self.inside(to):
                self.jumps[to].add(f)
                if st.sp:
                    self.open.add((f, to))
                if to not in self.starts:
                    self.note('crossings', f, f'{at:08X} goes to {to:08X}, inside {self.owner(to)}')
                if st.sp or to not in self.starts:
                    if self.kind(to) == 'code':
                        todo.append((to, st.copy()))
                    continue
            else:
                self.outside[to].add(f)
            self.leave(f, at, st, f'goes to {to:08X}')

    def leave(self, f, at, st, how):
        if st.sp:
            self.note('stack', f, f'{at:08X} {how} with the stack at {st.sp}')
        lost = [r for r in SAVED if st.own[r] != 'caller']
        if lost:
            self.note('stack', f, f'{at:08X} {how} without putting back ' + ', '.join(f'r{r}' for r in lost))
        if st.own['pr'] != 'caller' and how == 'returns':
            self.note('stack', f, f'{at:08X} returns by a changed pr')

    def owner(self, at):
        for b in self.blocks:
            if b[0] <= at < b[1]:
                return f'{b[3]} ({b[0]:08X})'
        return 'nothing in the program'


def read_blocks(src):
    out = []
    for path in glob.glob(os.path.join(src, '**', '*.s'), recursive=True):
        head = open(path).readline()
        m = re.match(r"/\* (\S+): (?:CCE's|ours, where CCE had) ([0-9A-F]{8})-([0-9A-F]{8})(, data)?", head)
        if m:
            out.append((int(m[2], 16), int(m[3], 16) + 1, 'data' if m[4] else 'code', m[1]))
    return sorted(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('program')
    ap.add_argument('src')
    ap.add_argument('--blocks', help='read the boundaries from this file (start end code|data name) instead')
    ap.add_argument('--list', action='store_true', help='print every finding, not the first 20 of each kind')
    ap.add_argument('--base', type=lambda x: int(x, 16), default=BASE, help='where the program runs (06028000)')
    a = ap.parse_args()
    globals()['BASE'] = a.base
    data = open(a.program, 'rb').read()
    if a.blocks:
        blocks = [(int(s, 16), int(e, 16), k, n) for s, e, k, n in (l.split() for l in open(a.blocks))]
    else:
        blocks = read_blocks(a.src)
    m = March(data, blocks)
    # march
    at, holes = BASE, []
    for s, e, _, name in blocks:
        if s != at:
            holes.append(f'{min(s, at):08X}-{max(s, at) - 1:08X} is {"in no block" if s > at else "in two blocks"} (before {name})')
        at = max(at, e)
    if at != m.end:
        holes.append(f'the blocks end at {at:08X}, the program at {m.end:08X}')
    code = [b for b in blocks if b[2] == 'code']
    m.walk_all()
    # every long that holds an address in the program
    for at in range(BASE, m.end - 3, 2):
        if at & 3 == 0 or m.use.get(at, (None,))[0] == 'constant':
            v = m.u32(at) & 0xDFFFFFFF
            if m.inside(v) and m.use.get(at, (None,))[0] in ('constant', None):
                m.named[v].add(at)
    # what the march did not come by in the functions, piece by piece from the front
    left, odd = [], []
    for s, e, _, name in code:
        at = s
        while at < e:
            if at in m.use:
                at += 1
                continue
            z = at
            while z < e and z not in m.use:
                z += 1
            what, n = m.explain(at, z, name) or (None, z - at)
            body = data[at - BASE:at + n - BASE]
            if what == 'filler' and n == 2 and at & 3 == 2:
                pass
            elif what:
                odd.append((at, at + n, name, body, what))
            else:
                left.append((at, z, name, body))
            if what and what.startswith('code'):
                for x in range(at, at + n):
                    m.use[x] = (what, s)
                for x in range(at, at + n, 2):
                    op = decode(x, m.u16(x))
                    if op.lit is not None and op.size:
                        for y in range(op.lit, op.lit + op.size):
                            m.use.setdefault(y, ('constant', s))
            elif what:
                for x in range(at, at + n):
                    m.use[x] = (what, s)
                    m.odd.add(x)
            at += n
    kinds = defaultdict(int)
    for s, e, k, _ in blocks:
        for x in range(s, e):
            kinds['data block' if k == 'data' else m.use.get(x, ('unexplained',))[0]] += 1
    show = (lambda l: l) if a.list else (lambda l: l[:20] + ([f'... and {len(l) - 20} more'] if len(l) > 20 else []))
    print(f'{a.program}: {len(data)} bytes, {len(blocks)} blocks, {len(code)} functions')
    print('  ' + ', '.join(f'{v} {k}' for k, v in sorted(kinds.items(), key=lambda x: -x[1])))
    print(f'march: {len(holes)} places wrong')
    for h in holes:
        print('  ' + h)
    print(f'nothing leads to, but known for what they are: {len(odd)} places, {sum(z - at for at, z, *_ in odd)} bytes')
    for l in show([f'  {at:08X}-{z - 1:08X} in {name}: {what}: {body[:12].hex(" ", 2)}' for at, z, name, body, what in odd]):
        print(l)
    print(f'left over in functions: {len(left)} places, {sum(z - at for at, z, *_ in left)} bytes')
    for l in show([f'  {at:08X}-{z - 1:08X} in {name}: {body[:16].hex(" ", 2)}' for at, z, name, body in left]):
        print(l)
    nobody, branch_only, table = [], [], []
    for s, e, _, name in code:
        if s == BASE or m.calls.get(s):
            continue
        if m.named.get(s):
            holders = {m.owner(x) for x in m.named[s]}
            if all(x not in m.use for x in m.named[s]):
                table.append(f'  {s:08X} {name}: only in data, {", ".join(f"{x:08X}" for x in sorted(m.named[s]))[:60]}')
        elif m.jumps.get(s):
            branch_only.append(f'  {s:08X} {name}: only by a branch, from ' + ', '.join(m.owner(x) for x in sorted(m.jumps[s])))
        else:
            nobody.append(f'  {s:08X} {name}')
    for what, l in (('starts only a branch reaches', branch_only), ('starts only a table names', table), ('starts nothing leads to', nobody)):
        print(f'{what}: {len(l)}')
        for x in show(l):
            print(x)
    names = {b[0]: b[3] for b in blocks}
    for what in ('crossings', 'runs on', 'indirect', 'by a variable', 'bytes', 'stack', 'borrowed'):
        l = m.notes[what]
        print(f'{what}: {len(l)} in {len({f for f, _ in l})} functions')
        for x in show([f'  {names[f]} ({f:08X}): {t}' for f, t in l]):
            print(x)


if __name__ == '__main__':
    main()
