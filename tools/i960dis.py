"""Disassembler for the arcade Daytona USA's main program (Sega Model 2, Intel i960KB).

    i960dis.py DIR dis START [END]     a listing (END: an address, or +bytes; default: the function)
    i960dis.py DIR xref ADDRESS        who calls, jumps to or names an address
    i960dis.py DIR funcs               every function found, with its size, callers and callees
    i960dis.py DIR all OUT             the whole program, function by function

DIR holds maincpu.bin (at 0) and main_data.bin (at 0x02000000), unpacked from the ROM.
"""
import bisect
import collections
import os
import struct
import sys

REGS = ['pfp', 'sp', 'rip'] + ['r%d' % i for i in range(3, 16)] + ['g%d' % i for i in range(15)] + ['fp']
FREGS = {0: 'fp0', 1: 'fp1', 2: 'fp2', 3: 'fp3', 0x10: '0.0f', 0x16: '1.0f'}
CTRL = {0x08: 'b', 0x09: 'call', 0x0a: 'ret', 0x0b: 'bal', 0x10: 'bno', 0x11: 'bg', 0x12: 'be', 0x13: 'bge',
        0x14: 'bl', 0x15: 'bne', 0x16: 'ble', 0x17: 'bo', 0x18: 'faultno', 0x19: 'faultg', 0x1a: 'faulte',
        0x1b: 'faultge', 0x1c: 'faultl', 0x1d: 'faultne', 0x1e: 'faultle', 0x1f: 'faulto'}
COBR = {0x20: 'testno', 0x21: 'testg', 0x22: 'teste', 0x23: 'testge', 0x24: 'testl', 0x25: 'testne',
        0x26: 'testle', 0x27: 'testo', 0x30: 'bbc', 0x31: 'cmpobg', 0x32: 'cmpobe', 0x33: 'cmpobge',
        0x34: 'cmpobl', 0x35: 'cmpobne', 0x36: 'cmpoble', 0x37: 'bbs', 0x38: 'cmpibno', 0x39: 'cmpibg',
        0x3a: 'cmpibe', 0x3b: 'cmpibge', 0x3c: 'cmpibl', 0x3d: 'cmpibne', 0x3e: 'cmpible', 0x3f: 'cmpibo'}
MEM = {0x80: ('ldob', 1), 0x82: ('stob', 1), 0x84: ('bx', 0), 0x85: ('balx', 1), 0x86: ('callx', 0),
       0x88: ('ldos', 1), 0x8a: ('stos', 1), 0x8c: ('lda', 1), 0x90: ('ld', 1), 0x92: ('st', 1),
       0x98: ('ldl', 1), 0x9a: ('stl', 1), 0xa0: ('ldt', 1), 0xa2: ('stt', 1), 0xb0: ('ldq', 1),
       0xb2: ('stq', 1), 0xc0: ('ldib', 1), 0xc2: ('stib', 1), 0xc8: ('ldis', 1), 0xca: ('stis', 1)}
# name, operands: 3 = src1, src2, dst; 2 = src1, dst; c = src1, src2 (compare); 1 = src1; 0 = none
REG = {
    0x580: ('notbit', '3'), 0x581: ('and', '3'), 0x582: ('andnot', '3'), 0x583: ('setbit', '3'),
    0x584: ('notand', '3'), 0x586: ('xor', '3'), 0x587: ('or', '3'), 0x588: ('nor', '3'), 0x589: ('xnor', '3'),
    0x58a: ('not', '2'), 0x58b: ('ornot', '3'), 0x58c: ('clrbit', '3'), 0x58d: ('notor', '3'),
    0x58e: ('nand', '3'), 0x58f: ('alterbit', '3'),
    0x590: ('addo', '3'), 0x591: ('addi', '3'), 0x592: ('subo', '3'), 0x593: ('subi', '3'),
    0x598: ('shro', '3'), 0x59a: ('shrdi', '3'), 0x59b: ('shri', '3'), 0x59c: ('shlo', '3'),
    0x59d: ('rotate', '3'), 0x59e: ('shli', '3'),
    0x5a0: ('cmpo', 'c'), 0x5a1: ('cmpi', 'c'), 0x5a2: ('concmpo', 'c'), 0x5a3: ('concmpi', 'c'),
    0x5a4: ('cmpinco', '3'), 0x5a5: ('cmpinci', '3'), 0x5a6: ('cmpdeco', '3'), 0x5a7: ('cmpdeci', '3'),
    0x5ac: ('scanbyte', 'c'), 0x5ae: ('chkbit', 'c'), 0x5b0: ('addc', '3'), 0x5b2: ('subc', '3'),
    0x5cc: ('mov', '2'), 0x5dc: ('movl', '2'), 0x5ec: ('movt', '2'), 0x5fc: ('movq', '2'),
    0x600: ('synmov', 'c'), 0x601: ('synmovl', 'c'), 0x602: ('synmovq', 'c'), 0x603: ('cmpstr', '3'),
    0x604: ('movqstr', '3'), 0x605: ('movstr', '3'), 0x610: ('atmod', '3'), 0x612: ('atadd', '3'),
    0x615: ('synld', '2'), 0x630: ('sdma', '3'), 0x640: ('spanbit', '2'), 0x641: ('scanbit', '2'),
    0x642: ('daddc', '3'), 0x643: ('dsubc', '3'), 0x644: ('dmovt', '2'), 0x645: ('modac', '3'),
    0x650: ('modify', '3'), 0x651: ('extract', '3'), 0x654: ('modtc', '3'), 0x655: ('modpc', '3'),
    0x660: ('calls', '1'), 0x66b: ('mark', '0'), 0x66c: ('fmark', '0'), 0x66d: ('flushreg', '0'),
    0x66f: ('syncf', '0'), 0x670: ('emul', '3'), 0x671: ('ediv', '3'),
    0x674: ('cvtir', 'f2i'), 0x675: ('cvtilr', 'f2i'), 0x676: ('scalerl', 'f3i'), 0x677: ('scaler', 'f3i'),
    0x680: ('atanr', 'f3'), 0x681: ('logepr', 'f3'), 0x682: ('logr', 'f3'), 0x683: ('remr', 'f3'),
    0x684: ('cmpor', 'fc'), 0x685: ('cmpr', 'fc'), 0x688: ('sqrtr', 'f2'), 0x689: ('expr', 'f2'),
    0x68a: ('logbnr', 'f2'), 0x68b: ('roundr', 'f2'), 0x68c: ('sinr', 'f2'), 0x68d: ('cosr', 'f2'),
    0x68e: ('tanr', 'f2'), 0x68f: ('classr', 'f1'),
    0x690: ('atanrl', 'f3'), 0x694: ('cmporl', 'fc'), 0x695: ('cmprl', 'fc'), 0x698: ('sqrtrl', 'f2'),
    0x69b: ('roundrl', 'f2'), 0x69c: ('sinrl', 'f2'), 0x69d: ('cosrl', 'f2'), 0x69e: ('tanrl', 'f2'),
    0x6c0: ('cvtri', 'f2o'), 0x6c1: ('cvtril', 'f2o'), 0x6c2: ('cvtzri', 'f2o'), 0x6c3: ('cvtzril', 'f2o'),
    0x6c9: ('movr', 'f2'), 0x6d9: ('movrl', 'f2'), 0x6e1: ('movre', 'f2'), 0x6e2: ('cpysre', 'f3'),
    0x6e3: ('cpyrsre', 'f3'),
    0x701: ('mulo', '3'), 0x708: ('remo', '3'), 0x70b: ('divo', '3'), 0x741: ('muli', '3'),
    0x748: ('remi', '3'), 0x749: ('modi', '3'), 0x74b: ('divi', '3'),
    0x78b: ('divr', 'f3'), 0x78c: ('mulr', 'f3'), 0x78d: ('subr', 'f3'), 0x78f: ('addr', 'f3'),
    0x79b: ('divrl', 'f3'), 0x79c: ('mulrl', 'f3'), 0x79d: ('subrl', 'f3'), 0x79f: ('addrl', 'f3'),
}
DATA = 0x02000000


class Insn:
    __slots__ = ('at', 'size', 'text', 'kind', 'target', 'ref', 'name')

    def __init__(self, at, size, name, text, kind='', target=None, ref=None):
        self.at, self.size, self.name, self.text = at, size, name, text
        self.kind, self.target, self.ref = kind, target, ref


class Rom:
    def __init__(self, folder):
        self.main = open(os.path.join(folder, 'maincpu.bin'), 'rb').read()
        self.data = open(os.path.join(folder, 'main_data.bin'), 'rb').read()

    def read(self, at, n):
        if at + n <= len(self.main):
            return self.main[at:at + n]
        if 0x220000 <= at and at + n <= 0x240000:
            return self.main[at - 0x200000:at - 0x200000 + n]
        if DATA <= at and at + n <= DATA + len(self.data):
            return self.data[at - DATA:at - DATA + n]
        return None

    def u32(self, at):
        b = self.read(at, 4)
        return None if b is None else struct.unpack('<I', b)[0]

    def f32(self, at):
        b = self.read(at, 4)
        return None if b is None else struct.unpack('<f', b)[0]


def as_float(v):
    e = v >> 23 & 0xff
    if v and 0x60 <= e <= 0x9a:
        return struct.unpack('<f', struct.pack('<I', v))[0]
    return None


def decode(rom, at):
    w = rom.u32(at)
    if w is None:
        return None
    op = w >> 24
    if op in CTRL:
        n = CTRL[op]
        if n == 'ret':
            return Insn(at, 4, n, 'ret', 'ret')
        d = w & 0xfffffc
        if d & 0x800000:
            d -= 0x1000000
        t = at + d & 0xffffffff
        kind = {'b': 'jump', 'call': 'call', 'bal': 'call'}.get(n, 'branch')
        return Insn(at, 4, n, '%-8s%08x' % (n, t), kind, t)
    if op in COBR:
        n = COBR[op]
        s1 = w >> 19 & 31
        a = str(s1) if w & 0x2000 else REGS[s1]
        if op < 0x28:
            return Insn(at, 4, n, '%-8s%s' % (n, REGS[s1]))
        d = w & 0x1ffc
        if d & 0x1000:
            d -= 0x2000
        t = at + d & 0xffffffff
        return Insn(at, 4, n, '%-8s%s, %s, %08x' % (n, a, REGS[w >> 14 & 31], t), 'branch', t)
    if op in MEM:
        n, regs = MEM[op]
        rd, ab, mode = REGS[w >> 19 & 31], REGS[w >> 14 & 31], w >> 10 & 15
        ref, size = None, 4
        if not w & 0x1000:
            off = w & 0xfff
            ea = '0x%x(%s)' % (off, ab) if w & 0x2000 else '0x%x' % off
            if not w & 0x2000:
                ref = off
        else:
            idx = '[%s*%d]' % (REGS[w & 31], 1 << (w >> 7 & 7))
            disp = None
            if mode in (5, 12, 13, 14, 15):
                disp, size = rom.u32(at + 4), 8
                if disp is None:
                    return None
            if mode == 4:
                ea = '(%s)' % ab
            elif mode == 5:
                ref = at + 8 + disp & 0xffffffff
                ea = '%08x' % ref
            elif mode == 7:
                ea = '(%s)%s' % (ab, idx)
            elif mode == 12:
                ref, ea = disp, '0x%x' % disp
            elif mode == 13:
                ref, ea = disp, '0x%x(%s)' % (disp, ab)
            elif mode == 14:
                ref, ea = disp, '0x%x%s' % (disp, idx)
            elif mode == 15:
                ref, ea = disp, '0x%x(%s)%s' % (disp, ab, idx)
            else:
                return None
        kind, target = '', None
        direct = mode in (5, 12) and w & 0x1000 or not w & 0x3000
        if n in ('bx', 'callx', 'balx'):
            kind = {'bx': 'jumpx', 'callx': 'call', 'balx': 'call'}[n]
            if direct:
                target = ref
                kind = 'jump' if n == 'bx' else 'call'
        if n[0] == 's':
            text = '%-8s%s, %s' % (n, rd, ea)
        elif regs:
            text = '%-8s%s, %s' % (n, ea, rd)
        else:
            text = '%-8s%s' % (n, ea)
        if n == 'lda' and ref is not None:
            f = as_float(ref)
            if f is not None:
                text += '   ; %.6g' % f
        return Insn(at, size, n, text, kind, target, ref)
    if 0x58 <= op <= 0x7f:
        key = op << 4 | w >> 7 & 15
        if key not in REG:
            return None
        n, form = REG[key]
        s1, s2, d = w & 31, w >> 14 & 31, w >> 19 & 31
        m1, m2, m3 = w >> 11 & 1, w >> 12 & 1, w >> 13 & 1

        def g(v, m):
            return str(v) if m else REGS[v]

        def f(v, m):
            return FREGS.get(v, 'f?%d' % v) if m else REGS[v]
        if form == '3':
            ops = [g(s1, m1), g(s2, m2), REGS[d]]
        elif form == '2':
            ops = [g(s1, m1), REGS[d]]
        elif form == 'c':
            ops = [g(s1, m1), g(s2, m2)]
        elif form == '1':
            ops = [g(s1, m1)]
        elif form == 'f3':
            ops = [f(s1, m1), f(s2, m2), f(d, m3)]
        elif form == 'f3i':
            ops = [g(s1, m1), f(s2, m2), f(d, m3)]
        elif form == 'f2':
            ops = [f(s1, m1), f(d, m3)]
        elif form == 'f2i':
            ops = [g(s1, m1), f(d, m3)]
        elif form == 'f2o':
            ops = [f(s1, m1), REGS[d]]
        elif form == 'fc':
            ops = [f(s1, m1), f(s2, m2)]
        elif form == 'f1':
            ops = [f(s1, m1)]
        else:
            ops = []
        return Insn(at, 4, n, ('%-8s' % n + ', '.join(ops)).rstrip())
    return None


class Program:
    """Every function reached from calls, and from code addresses found in tables."""

    def __init__(self, rom):
        self.rom = rom
        self.code = {}
        self.funcs = {}
        self.xref = collections.defaultdict(list)
        self.explore()

    def is_code(self, a):
        return a is not None and a & 3 == 0 and (0xc0 <= a < 0x20000 or 0x220000 <= a < 0x240000)

    def walk(self, start):
        """The instructions of one function, or None where it runs into something that is no code."""
        todo, seen = [start], {}
        while todo:
            a = todo.pop()
            while a not in seen:
                i = self.code.get(a) or decode(self.rom, a)
                if i is None or not self.is_code(a):
                    return None
                seen[a] = i
                if i.kind in ('branch', 'jump') and i.target is not None:
                    if i.target != a and self.is_code(i.target):
                        if not (i.kind == 'jump' and i.target in self.funcs):
                            todo.append(i.target)
                if i.kind in ('ret', 'jump', 'jumpx'):
                    break
                a += i.size
        return seen

    def add(self, start):
        if start in self.funcs:
            return []
        f = self.walk(start)
        if f is None:
            return []
        self.funcs[start] = f
        self.code.update(f)
        return [i.target for i in f.values() if i.kind == 'call' and self.is_code(i.target)]

    def explore(self):
        todo = []
        w = self.rom.u32(0x0c)
        todo += [w]
        # any call in the program region is a start: scan linearly for them
        for lo, hi in ((0xc0, 0x20000), (0x220000, 0x230000)):
            for a in range(lo, hi, 4):
                i = decode(self.rom, a)
                if i and i.kind == 'call' and self.is_code(i.target):
                    t = decode(self.rom, i.target)
                    if t:
                        todo.append(i.target)
        while todo:
            todo += self.add(todo.pop())
        # jump tables: ld TABLE[r*4] whose words are places in the code
        for i in list(self.code.values()):
            if i.name == 'ld' and i.ref is not None and '*4]' in i.text and self.rom.u32(i.ref) is not None:
                a = i.ref
                while self.is_code(self.rom.u32(a)) and self.rom.u32(a) >= 0x400:
                    todo += [self.rom.u32(a)]
                    a += 4
        # places named by a word anywhere, where the code before them ends
        for blob, base in ((self.rom.main[:0x20000], 0), (self.rom.main[0x20000:], 0x220000),
                           (self.rom.data[0x800000:], 0x02800000)):
            for k, v in enumerate(struct.unpack('<%dI' % (len(blob) // 4), blob)):
                if self.is_code(v) and v >= 0x400 and v not in self.code:
                    b = self.rom.u32(v - 4)
                    if b == 0x0a000000 or b == 0 or b is not None and b >> 24 in (0x08, 0x84):
                        todo.append(v)
        while todo:
            todo += self.add(todo.pop())
        # functions named only by address, in tables or lda
        more = True
        while more:
            more = False
            for i in list(self.code.values()):
                if i.name == 'lda' and self.is_code(i.ref) and i.ref not in self.code and i.ref >= 0x1000:
                    new = self.add(i.ref)
                    while new:
                        more = True
                        new += self.add(new.pop())
        for a, i in self.code.items():
            for t in {i.target, i.ref} - {None}:
                self.xref[t].append(a)
        self.starts = sorted(self.funcs)

    def owner(self, a):
        n = bisect.bisect_right(self.starts, a) - 1
        for k in range(n, max(-1, n - 40), -1):
            if a in self.funcs[self.starts[k]]:
                return self.starts[k]
        return None

    def listing(self, start):
        f = self.funcs[start]
        out = ['', '; ---- FUN_%08x: %d instructions, called from %s' % (start, len(f), ', '.join(
            sorted({'%x' % (self.owner(x) or x) for x in self.xref.get(start, [])})) or 'nowhere found')]
        labels = {i.target for i in f.values() if i.kind in ('branch', 'jump')}
        last = None
        for a in sorted(f):
            i = f[a]
            if last is not None and a != last:
                out.append('        ...')
            t = i.text
            if i.name not in ('lda',) and i.ref is not None:
                v = self.rom.u32(i.ref) if not i.target else None
                if v is not None and i.name == 'ld':
                    fl = as_float(v)
                    t += '   ; = %x%s' % (v, ' %.6g' % fl if fl is not None else '')
            out.append('%s%08x  %s' % ('>' if a in labels else ' ', a, t))
            last = a + i.size
        return '\n'.join(out)


def main():
    rom = Rom(sys.argv[1])
    what = sys.argv[2]
    if what == 'dis':
        a = int(sys.argv[3], 16)
        if len(sys.argv) > 4:
            e = sys.argv[4]
            e = a + int(e[1:], 0) if e[0] == '+' else int(e, 16)
            while a < e:
                i = decode(rom, a)
                print('%08x  %s' % (a, i.text if i else '.word %08x' % rom.u32(a)))
                a += i.size if i else 4
        else:
            print(Program(rom).listing(a))
        return
    p = Program(rom)
    if what == 'xref':
        t = int(sys.argv[3], 16)
        for a in sorted(p.xref.get(t, [])):
            print('%08x in %x  %s' % (a, p.owner(a) or 0, p.code[a].text))
    elif what == 'funcs':
        for s in p.starts:
            f = p.funcs[s]
            print('%08x %5d  from %d  calls %s' % (s, len(f), len(p.xref.get(s, [])), ' '.join(
                '%x' % t for t in sorted({i.target for i in f.values() if i.kind == 'call' and i.target}))))
    elif what == 'all':
        with open(sys.argv[3], 'w') as o:
            for s in p.starts:
                o.write(p.listing(s) + '\n')
        print(len(p.starts), 'functions,', len(p.code), 'instructions')


if __name__ == '__main__':
    main()
