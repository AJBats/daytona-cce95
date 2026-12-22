"""Runs SH-2 code for real, on a copy of the Saturn's memory: the driving test's other half (drive.py).

It shares nothing with prove.py, on purpose: a mistake about what an instruction does would have to be made
twice to go unseen. Each run of instructions up to a branch is turned into Python the first time it is
reached. Work RAM is memory; the divider works; any other register of the hardware reads back what was last
written to it, or 0.
"""
import struct

M = 0xFFFFFFFF
HIGH, LOW = 0x06000000, 0x00200000


class Stuck(Exception):
    pass


def sx(v, b):
    return ((v & (1 << b) - 1) ^ 1 << b - 1) - (1 << b - 1) & M


def signed(v):
    return v - 0x100000000 if v & 0x80000000 else v


class CPU:
    def __init__(self, high, low):
        self.high, self.low, self.io = bytearray(high), bytearray(low), {}
        self.r = [0] * 16
        self.t = self.pr = self.gbr = self.mach = self.macl = self.vbr = self.q = self.m = 0
        self.sr = 0xF0
        self.blocks = {}
        self.ran = set()                    # blocks run: their first address
        self.log = None                     # every write to memory, if a list
        self.reads = set()                  # (address, bytes) read in the race program

    # --- memory

    def place(self, a, n):
        if a & n - 1:
            raise Stuck(f'address error: {n} bytes at {a:08X}')
        if a < 0xC0000000:
            p = a & 0x1FFFFFFF
            if p >> 20 == 0x060:
                return self.high, p & 0xFFFFF
            if p >> 20 == 0x002:
                return self.low, p & 0xFFFFF
        return None, a

    def rd(self, a, n):
        a &= M
        mem, o = self.place(a, n)
        if mem is not None:
            if 0x28000 <= o < 0x51608 and mem is self.high:
                self.reads.add((o, n))
            return int.from_bytes(mem[o:o + n], 'big')
        if o >> 29 in (0, 1):
            o &= 0x1FFFFFFF
        return int.from_bytes(bytes(self.io.get(o + i, 0) for i in range(n)), 'big')

    def wr(self, a, n, v):
        a &= M
        v &= (1 << 8 * n) - 1
        mem, o = self.place(a, n)
        if self.log is not None:
            self.log.append((a, n, v))
        if mem is not None:
            mem[o:o + n] = v.to_bytes(n, 'big')
            return
        if o >> 29 in (0, 1):
            o &= 0x1FFFFFFF
        for i, b in enumerate(v.to_bytes(n, 'big')):
            self.io[o + i] = b
        if o & 0xFFFFFFE0 == 0xFFFFFF00:
            self.divide(o & 0x1F, v)

    def divide(self, reg, v):
        get = lambda k: self.rd(0xFFFFFF00 + k, 4)       # noqa: E731

        def put(k, x):
            for i, b in enumerate((x & M).to_bytes(4, 'big')):
                self.io[0xFFFFFF00 + k + i] = b
        if reg == 0x04:                     # DVDNT: 32 / 32
            put(0x10, M if v & 0x80000000 else 0)
            put(0x14, v)
            n = signed(v)
        elif reg == 0x14:                   # DVDNTL: 64 / 32
            n = signed(get(0x10)) << 32 | v
        else:
            return
        d = signed(get(0))
        if d == 0:
            q, rest, over = 0, 0, True
        else:
            q = abs(n) // abs(d)
            q = -q if (n < 0) != (d < 0) else q
            rest = n - q * d
            over = not -0x80000000 <= q <= 0x7FFFFFFF
        if over:
            q = 0x7FFFFFFF if (n < 0) == (d < 0) else -0x80000000
            put(0x08, get(0x08) | 1)
        put(0x04, q)
        put(0x14, q)
        put(0x1C, q)
        put(0x10, rest)
        put(0x18, rest)

    # --- translation

    def one(self, w, pc, slot_to=None):
        """Python lines for an instruction that isn't a branch. slot_to: in the delay slot of a branch there."""
        h, n, m, l, d = w >> 12, w >> 8 & 15, w >> 4 & 15, w & 15, w & 0xFF
        N, K = f'r[{n}]', f'r[{m}]'
        sz = {0: 1, 1: 2, 2: 4}
        base = pc + 4 if slot_to is None else slot_to + 2

        def ext(e, k):
            return e if k == 4 else f'sx({e},{8 * k})'
        if w == 9:
            return []
        if h == 0:
            if l in (4, 5, 6):
                return [f'wr(r[0]+{N},{sz[l - 4]},{K})']
            if l in (12, 13, 14):
                k = sz[l - 12]
                return [f'{N}=' + ext(f'rd(r[0]+{K},{k})', k)]
            if l == 7:
                return [f'c.macl={N}*{K}&M']
            if l == 15:
                return [f'x=signed(rd({N},4))', f'{N}={N}+4&M', f'y=signed(rd({K},4))', f'{K}={K}+4&M', 'c.mac_l(x,y)']
            return {0x02: [f'{N}=c.sr&~0x301|c.m<<9|c.q<<8|c.t'], 0x12: [f'{N}=c.gbr'], 0x22: [f'{N}=c.vbr'],
                    0x0A: [f'{N}=c.mach'], 0x1A: [f'{N}=c.macl'], 0x2A: [f'{N}=c.pr'], 0x29: [f'{N}=c.t'],
                    0x08: ['c.t=0'], 0x18: ['c.t=1'], 0x28: ['c.mach=c.macl=0'], 0x19: ['c.m=c.q=c.t=0']}[d]
        if h == 1:
            return [f'wr({N}+{4 * l},4,{K})']
        if h == 2:
            if l < 3:
                return [f'wr({N},{sz[l]},{K})']
            if 4 <= l < 7:
                return [f'x={K}', f'{N}={N}-{sz[l - 4]}&M', f'wr({N},{sz[l - 4]},x)']
            return {7: [f'c.q={N}>>31', f'c.m={K}>>31', 'c.t=c.q^c.m'], 8: [f'c.t=int({N}&{K}==0)'], 9: [f'{N}&={K}'],
                    10: [f'{N}^={K}'], 11: [f'{N}|={K}'],
                    12: [f'x={N}^{K}', 'c.t=int(not(x&0xFF000000 and x&0xFF0000 and x&0xFF00 and x&0xFF))'],
                    13: [f'{N}={K}<<16&M|{N}>>16'], 14: [f'c.macl=({N}&0xFFFF)*({K}&0xFFFF)'],
                    15: [f'c.macl=signed(sx({N},16))*signed(sx({K},16))&M']}[l]
        if h == 3:
            return {0: [f'c.t=int({N}=={K})'], 2: [f'c.t=int({N}>={K})'], 3: [f'c.t=int(signed({N})>=signed({K}))'],
                    4: [f'c.div1({n},{m})'], 5: [f'x={N}*{K}', 'c.mach=x>>32;c.macl=x&M'], 6: [f'c.t=int({N}>{K})'],
                    7: [f'c.t=int(signed({N})>signed({K}))'], 8: [f'{N}={N}-{K}&M'],
                    10: [f'x={N}-{K}-c.t', f'{N}=x&M;c.t=int(x<0)'],
                    11: [f'x=signed({N})-signed({K})', f'{N}=x&M;c.t=int(not -0x80000000<=x<=0x7FFFFFFF)'],
                    12: [f'{N}={N}+{K}&M'],
                    13: [f'x=signed({N})*signed({K})', 'c.mach=x>>32&M;c.macl=x&M'],
                    14: [f'x={N}+{K}+c.t', f'{N}=x&M;c.t=x>>32'],
                    15: [f'x=signed({N})+signed({K})', f'{N}=x&M;c.t=int(not -0x80000000<=x<=0x7FFFFFFF)']}[l]
        if h == 4:
            if l == 15:
                return [f'x=signed(sx(rd({N},2),16))', f'{N}={N}+2&M', f'y=signed(sx(rd({K},2),16))', f'{K}={K}+2&M',
                        'c.mac_w(x,y)']
            sr = 'c.sr=x&0x3F3;c.m=x>>9&1;c.q=x>>8&1;c.t=x&1'
            push = {0x02: 'c.mach', 0x12: 'c.macl', 0x22: 'c.pr', 0x03: '(c.sr&~0x301|c.m<<9|c.q<<8|c.t)',
                    0x13: 'c.gbr', 0x23: 'c.vbr'}
            pop = {0x06: 'c.mach=x', 0x16: 'c.macl=x', 0x26: 'c.pr=x', 0x07: sr, 0x17: 'c.gbr=x', 0x27: 'c.vbr=x'}
            put = {0x0A: 'c.mach=x', 0x1A: 'c.macl=x', 0x2A: 'c.pr=x', 0x0E: sr, 0x1E: 'c.gbr=x', 0x2E: 'c.vbr=x'}
            if d in push:
                return [f'x={push[d]}', f'{N}={N}-4&M', f'wr({N},4,x)']
            if d in pop:
                return [f'x=rd({N},4)', f'{N}={N}+4&M', pop[d]]
            if d in put:
                return [f'x={N}', put[d]]
            return {0x00: [f'c.t={N}>>31', f'{N}={N}<<1&M'], 0x20: [f'c.t={N}>>31', f'{N}={N}<<1&M'],
                    0x01: [f'c.t={N}&1', f'{N}>>=1'], 0x21: [f'c.t={N}&1', f'{N}={N}>>1|{N}&0x80000000'],
                    0x04: [f'c.t={N}>>31', f'{N}={N}<<1&M|c.t'], 0x05: [f'c.t={N}&1', f'{N}={N}>>1|c.t<<31'],
                    0x24: [f'x={N}>>31', f'{N}={N}<<1&M|c.t', 'c.t=x'],
                    0x25: [f'x={N}&1', f'{N}={N}>>1|c.t<<31', 'c.t=x'],
                    0x08: [f'{N}={N}<<2&M'], 0x18: [f'{N}={N}<<8&M'], 0x28: [f'{N}={N}<<16&M'],
                    0x09: [f'{N}>>=2'], 0x19: [f'{N}>>=8'], 0x29: [f'{N}>>=16'],
                    0x10: [f'{N}={N}-1&M', f'c.t=int({N}==0)'], 0x11: [f'c.t=int({N}<0x80000000)'],
                    0x15: [f'c.t=int(0<{N}<0x80000000)'],
                    0x1B: [f'x=rd({N},1)', 'c.t=int(x==0)', f'wr({N},1,x|0x80)']}[d]
        if h == 5:
            return [f'{N}=rd({K}+{4 * l},4)']
        if h == 6:
            if l < 3:
                return [f'{N}=' + ext(f'rd({K},{sz[l]})', sz[l])]
            if 4 <= l < 7:
                k = sz[l - 4]
                return [f'x=' + ext(f'rd({K},{k})', k), f'{K}={K}+{k}&M', f'{N}=x']
            return {3: [f'{N}={K}'], 7: [f'{N}={K}^M'], 8: [f'x={K}', f'{N}=x&0xFFFF0000|(x&0xFF)<<8|x>>8&0xFF'],
                    9: [f'x={K}', f'{N}=x<<16&M|x>>16'], 10: [f'x=-{K}-c.t', f'{N}=x&M;c.t=int(x<0)'],
                    11: [f'{N}=-{K}&M'], 12: [f'{N}={K}&0xFF'], 13: [f'{N}={K}&0xFFFF'], 14: [f'{N}=sx({K},8)'],
                    15: [f'{N}=sx({K},16)']}[l]
        if h == 7:
            return [f'{N}={N}+{sx(d, 8)}&M']
        if h == 8:
            return {0: [f'wr({K}+{l},1,r[0])'], 1: [f'wr({K}+{2 * l},2,r[0])'], 4: [f'r[0]=sx(rd({K}+{l},1),8)'],
                    5: [f'r[0]=sx(rd({K}+{2 * l},2),16)'], 8: [f'c.t=int(r[0]=={sx(d, 8)})']}[n]
        if h == 9:
            return [f'{N}=sx(rd({base + 2 * d},2),16)']
        if h == 0xC:
            a = f'c.gbr+r[0]'
            return {0: [f'wr(c.gbr+{d},1,r[0])'], 1: [f'wr(c.gbr+{2 * d},2,r[0])'], 2: [f'wr(c.gbr+{4 * d},4,r[0])'],
                    4: [f'r[0]=sx(rd(c.gbr+{d},1),8)'], 5: [f'r[0]=sx(rd(c.gbr+{2 * d},2),16)'],
                    6: [f'r[0]=rd(c.gbr+{4 * d},4)'], 7: [f'r[0]={(base & ~3) + 4 * d}'],
                    8: [f'c.t=int(r[0]&{d}==0)'], 9: [f'r[0]&={d}'], 10: [f'r[0]^={d}'], 11: [f'r[0]|={d}'],
                    12: [f'c.t=int(rd({a},1)&{d}==0)'], 13: [f'wr({a},1,rd({a},1)&{d})'],
                    14: [f'wr({a},1,rd({a},1)^{d})'], 15: [f'wr({a},1,rd({a},1)|{d})']}[n]
        if h == 0xD:
            return [f'{N}=rd({(base & ~3) + 4 * d},4)']
        if h == 0xE:
            return [f'{N}={sx(d, 8)}']
        raise KeyError(w)

    def block(self, start):
        """A function that runs from start to the next branch and returns where it went."""
        src, pc, count = [], start, 0

        def line(pc, to=None):
            w = self.rd(pc, 2)
            try:
                return self.one(w, pc, to)
            except KeyError:
                return [f'raise Stuck("{pc:08X}: {w:04X} is no instruction")']
        while True:
            w = self.rd(pc, 2)
            h, d = w >> 12, w & 0xFF
            count += 1
            if h in (0xA, 0xB):
                to = pc + 4 + 2 * ((w & 0xFFF ^ 0x800) - 0x800)
                src += ([f'c.pr={pc + 4}'] if h == 0xB else []) + line(pc + 2, to) + \
                    ['c.wipe()', f'return {to}']
                break
            if w >> 8 in (0x89, 0x8B, 0x8D, 0x8F):
                to, on = pc + 4 + 2 * ((d ^ 0x80) - 0x80), pc + 2
                src.append(f'go=c.t=={int(w >> 8 in (0x89, 0x8D))}')
                if w >> 8 >= 0x8D:
                    on = pc + 4
                    src += line(pc + 2)
                src.append(f'return {to} if go else {on}')
                break
            if h == 4 and d in (0x0B, 0x2B) or h == 0 and d in (0x03, 0x23):
                k = f'r[{w >> 8 & 15}]' + (f'+{pc + 4}&M' if h == 0 else '')
                src += [f'go={k}'] + ([f'c.pr={pc + 4}'] if d in (0x0B, 0x03) else [])
                slot = self.rd(pc + 2, 2)
                src += line(pc + 2) if slot >> 12 not in (9, 0xD) and slot >> 8 != 0xC7 else \
                    [f'raise Stuck("{pc:08X}: a PC-relative load in a delay slot")']
                src += ['c.wipe()', 'return go']
                break
            if w == 0x000B:
                src += ['go=c.pr'] + line(pc + 2) + ['c.wipe()', 'return go']
                break
            src += line(pc)
            pc += 2
            if count > 400:
                src.append(f'return {pc}')
                break
        space = {'rd': self.rd, 'wr': self.wr, 'sx': sx, 'signed': signed, 'M': M, 'Stuck': Stuck}
        exec('def f(c,r):\n ' + '\n '.join(src), space)
        f = space['f']
        f.end = pc + 2
        f.count = count
        return f

    # --- the instructions too long for a line

    def wipe(self):
        """At a call, a return and a jump, clears what is under the stack pointer. It is dead: an interrupt may
        write there at any time. A few functions of CCE's read some of it all the same (a long of which they set
        half), and would find old return addresses, which are other numbers when code has moved."""
        mem, o = self.place(self.r[15], 4)
        if mem is not None and o >= 256:
            mem[o - 256:o] = bytes(256)

    def div1(self, n, m):
        r = self.r
        old_q, x, y = self.q, r[n], r[m]
        self.q = x >> 31
        x = (x << 1 | self.t) & M
        if old_q == self.m:
            z = x - y
            carry = int(z < 0)
        else:
            z = x + y
            carry = z >> 32
        self.q ^= self.m ^ carry
        self.t = int(self.q == self.m)
        r[n] = z & M

    def mac_l(self, x, y):
        v = (self.mach << 32 | self.macl)
        v = v - (1 << 64) if v >> 63 else v
        v += x * y
        if self.sr & 2:
            v = max(-(1 << 47), min((1 << 47) - 1, v))
        self.mach, self.macl = v >> 32 & M, v & M

    def mac_w(self, x, y):
        if self.sr & 2:
            v = signed(self.macl) + x * y
            if not -0x80000000 <= v <= 0x7FFFFFFF:
                self.mach |= 1
                v = max(-0x80000000, min(0x7FFFFFFF, v))
            self.macl = v & M
        else:
            v = (self.mach << 32 | self.macl) + x * y
            self.mach, self.macl = v >> 32 & M, v & M

    def call(self, at, r4=0, limit=3_000_000):
        """Call the function at an address and run until it returns."""
        back = 0x1FFFFFFE
        self.pr = back
        self.r[4] = r4
        pc, blocks, ran, r = at, self.blocks, self.ran, self.r
        while pc != back:
            f = blocks.get(pc)
            if f is None:
                f = blocks[pc] = self.block(pc)
                ran.add(pc)
            pc = f(self, r)
            limit -= f.count
            if limit < 0:
                raise Stuck(f'still running at {pc:08X}')
        return self.r[0]
