"""Proves that two builds of the race program do the same, wherever each has its code (docs/driving_proof.md).

It walks both programs side by side from the places the rest of the game enters them. A step takes a pair
of places, one in each, and runs both symbolically to the next conditional branch, call or return: registers
hold formulas over what they held at the start, not numbers. The step holds if both read the same addresses
in the same order, write the same values to the same addresses in the same order, and branch on the same
condition; then the places they go on to are pairs to check too. When no pair is left and none failed, no
input can make them differ: any run of one is a run of the other.

What may differ is where things are. An address inside one program pairs with an address in the other, and
making such a pair is a promise that is checked like the rest: code by walking it, data by comparing it.
Plain branches and jumps to a known place are followed without a trace, so code that was reached through a
jump out of a function and back is the same as code written in place. A register such a jump used differs
between the two; the walk carries which registers differ, and fails if anything uses one.

Anything it doesn't understand is a failure, never a pass.
"""
import collections
import struct

R = [f'r{i}' for i in range(16)]
REGS = R + ['t', 'pr', 'gbr', 'vbr', 'sr', 'mach', 'macl', 'q']      # q: SR's M and Q, div0u/div0s/div1's
M32 = 0xFFFFFFFF


class Unproven(Exception):
    pass


class Node(tuple):
    """A formula: (operation, operand ...). Each is made once, so the same formula is the same object."""
    __slots__ = ()
    __hash__ = object.__hash__

    def __eq__(self, other):
        return self is other

    def __ne__(self, other):
        return self is not other


_nodes = {}


def mk(*key):
    k = tuple([id(x) if type(x) is Node else x for x in key])
    n = _nodes.get(k)
    if n is None:
        n = _nodes[k] = Node(key)
    return n


def c(v):
    return mk('c', v & M32)


def s(v, bits):
    v &= (1 << bits) - 1
    return v - (1 << bits) if v >> bits - 1 else v


def isc(*xs):
    return all(x[0] == 'c' for x in xs)


def add(x, y):
    if isc(x):
        x, y = y, x
    if isc(y):
        if y[1] == 0:
            return x
        if isc(x):
            return c(x[1] + y[1])
        if x[0] == 'add' and isc(x[2]):
            return add(x[1], c(x[2][1] + y[1]))
    return mk('add', x, y)


FOLD1 = {
    'extsb': lambda v: s(v, 8), 'extsw': lambda v: s(v, 16), 'extub': lambda v: v & 0xFF,
    'extuw': lambda v: v & 0xFFFF, 'not': lambda v: ~v, 'neg': lambda v: -v,
    'swapb': lambda v: v & 0xFFFF0000 | (v & 0xFF) << 8 | v >> 8 & 0xFF, 'swapw': lambda v: v << 16 | v >> 16,
}
FOLD2 = {
    'and': lambda x, y: x & y, 'or': lambda x, y: x | y, 'xor': lambda x, y: x ^ y, 'sub': lambda x, y: x - y,
    'shl': lambda x, y: x << y, 'shr': lambda x, y: x >> y,
    'eq': lambda x, y: x == y, 'hs': lambda x, y: x >= y, 'hi': lambda x, y: x > y,
    'ge': lambda x, y: s(x, 32) >= s(y, 32), 'gt': lambda x, y: s(x, 32) > s(y, 32),
}


def op1(o, x):
    if isc(x):
        return c(int(FOLD1[o](x[1])))
    if o in ('extsb', 'extsw', 'extub', 'extuw') and x[0] == o:
        return x
    return mk(o, x)


def op2(o, x, y):
    if isc(x, y):
        return c(int(FOLD2[o](x[1], y[1])))
    if o == 'sub' and isc(y):
        return add(x, c(-y[1]))
    return mk(o, x, y)


class Image:
    """One build of the race program."""

    def __init__(self, data, base, traced, variables=None):
        self.data, self.base, self.end = data, base, base + len(data)
        self.variables = variables          # proof/variables.py's: where a had what stands at an address in this one
        self.traced = traced                # cave_check.py's Program of it, for its switch tables

    def inside(self, a, n=1):
        return self.base <= a and a + n <= self.end

    def word(self, a):
        if not self.inside(a, 2) or a & 1:
            raise Unproven(f'{a:08X} is outside the program')
        return struct.unpack_from('>H', self.data, a - self.base)[0]

    def long(self, a):
        if not self.inside(a, 4) or a & 3:
            raise Unproven(f'{a:08X} is no long in the program')
        return struct.unpack_from('>I', self.data, a - self.base)[0]

    def value(self, v):
        """A 32-bit constant, as a pointer if it is one into this program (through the cache or not)."""
        if self.inside(v & ~0x20000000):
            p = mk('p', v & ~0x20000000)
            return add(p, c(0x20000000)) if v & 0x20000000 else p
        return c(v) if self.variables is None else self.variables.value(v)


def at(node):
    """The address a pointer node stands for, or None."""
    if node[0] == 'p':
        return node[1]
    if node[0] == 'add' and node[1][0] == 'p' and isc(node[2]):
        v = node[1][1] + node[2][1] & M32
        return v & ~0x20000000
    return None


def offset(node, base):
    """How far a node is from base, or None."""
    if node is base:
        return 0
    if node[0] == 'add' and node[1] is base and isc(node[2]):
        return s(node[2][1], 32)
    return None


Block = collections.namedtuple('Block', 'events lits regs term pcs')
MAX_STEPS = 4000


def run(img, pc, regs, stack=False, inline=(), side=0, bad=frozenset()):
    """Run symbolically from pc to the end of the step. With stack, what this step pushes and pops again
    isn't an event (relaxed: it takes the stack's own cells to be reached through r15 only). inline: calls
    to these addresses are walked into. bad: longs on the stack, as offsets from r15, that differ."""
    r = dict(regs)
    events, lits, pcs, seen = [], [], [], set()
    slots = {}                              # stack: offset from r15 at the start -> value

    def sp_off(a):
        return offset(a, r15_0)

    r15_0 = r['r15']
    count = [0]
    stored = set()                          # offsets from r15 written in this step

    def load(a, size):
        if stack and size == 4:
            o = sp_off(a)
            if o is not None and o in slots:
                return slots[o]
        events.append(('ld', size, a))
        count[0] += 1
        if bad:
            o = sp_off(a)
            if o is not None and o not in stored:
                if size == 4 and o in bad:
                    return mk('x', side, ('stack', o))
                if any(o < k + 4 and k < o + size for k in bad):
                    raise Unproven('reads a part of a long on the stack that differs')
        return mk('ev', count[0], size)     # the count-th load's value, sign-extended as it is

    def store(a, size, v):
        if stack:
            o = sp_off(a)
            if o is not None and o < 0:
                if size != 4 or o & 3:
                    raise Unproven('a part of a pushed long written')
                slots[o] = v
                return
        if size < 4 and v[0] in ('extsb', 'extsw', 'extub', 'extuw'):
            if size == 1 or v[0][-1] == 'w':
                v = v[1]                    # only the low bits are stored
        if size < 4 and isc(v):
            v = c(v[1] & (0xFF if size == 1 else 0xFFFF))
        events.append(('st', size, a, v))
        o = sp_off(a)
        if o is not None and size == 4:
            stored.add(o)

    def setsr_t(v):
        r['t'] = v

    def step(pc, slot, to=None):
        """One instruction that isn't a branch; in the delay slot of one that goes to `to`."""
        w = img.word(pc)
        pcs.append(pc)
        h, n, m, l, d = w >> 12, w >> 8 & 15, w >> 4 & 15, w & 15, w & 0xFF
        rn, rm = R[n], R[m]
        N, M = r[rn], r[rm]
        if w == 0x0009:
            return
        if h == 0xE:
            r[rn] = c(s(d, 8))
        elif h == 0x7:
            r[rn] = add(N, c(s(d, 8)))
        elif h in (0x9, 0xD) or w >> 8 == 0xC7:
            if slot:                        # the PC is the branch's target's by then
                if to is None or h == 0xC:
                    raise Unproven(f'{pc:08X}: a PC-relative load in a delay slot')
                a = to + 2 + 2 * d if h == 0x9 else (to + 2 & ~3) + 4 * d
                r[rn] = c(s(img.word(a), 16)) if h == 0x9 else img.value(img.long(a))
                lits.append((a, 2 if h == 0x9 else 4))
            elif h == 0x9:
                a = pc + 4 + 2 * d
                r[rn] = c(s(img.word(a), 16))
                lits.append((a, 2))
            elif h == 0xD:
                a = (pc & ~3) + 4 + 4 * d
                r[rn] = img.value(img.long(a))
                lits.append((a, 4))
            else:
                r['r0'] = mk('p', (pc & ~3) + 4 + 4 * d)
        elif h == 0x6:
            if l < 3 or 4 <= l < 7:
                size = 1 << (l & 3)
                v = load(M, size)
                if l >= 4 and n != m:
                    r[rm] = add(M, c(size))
                r[rn] = v
            elif l == 3:
                r[rn] = M
            elif l == 10:                   # negc
                x = r['t']
                r[rn], r['t'] = mk('negc', M, x), mk('negct', M, x)
            else:
                r[rn] = op1({7: 'not', 8: 'swapb', 9: 'swapw', 11: 'neg', 12: 'extub', 13: 'extuw', 14: 'extsb',
                             15: 'extsw'}[l], M)
        elif h == 0x2:
            if l < 3:
                store(N, 1 << l, M)
            elif 4 <= l < 7:
                size = 1 << (l & 3)
                r[rn] = add(N, c(-size))
                store(r[rn], size, M)
            elif l == 7:
                r['t'], r['q'] = mk('div0st', N, M), mk('div0sq', N, M)
            elif l == 8:
                r['t'] = op2('eq', op2('and', N, M) if N is not M else N, c(0))
            elif l in (9, 10, 11):
                r[rn] = c(0) if l == 10 and N is M else op2({9: 'and', 10: 'xor', 11: 'or'}[l], N, M)
            elif l == 12:
                r['t'] = mk('cmpstr', N, M)
            elif l == 13:
                r[rn] = mk('xtrct', N, M)
            elif l in (14, 15):
                r['macl'] = mk('mulu' if l == 14 else 'muls', N, M)
            else:
                raise Unproven(f'{pc:08X}: {w:04X} is no instruction')
        elif h == 0x3:
            if l in (0, 2, 3, 6, 7):
                r['t'] = op2({0: 'eq', 2: 'hs', 3: 'ge', 6: 'hi', 7: 'gt'}[l], N, M)
            elif l == 4:
                x, q = r['t'], r['q']
                r[rn], r['t'], r['q'] = mk('div1', N, M, x, q), mk('div1t', N, M, x, q), mk('div1q', N, M, x, q)
            elif l in (5, 13):
                k = 'dmulu' if l == 5 else 'dmuls'
                r['mach'], r['macl'] = mk(k + 'h', N, M), mk(k + 'l', N, M)
            elif l == 8:
                r[rn] = c(0) if N is M else op2('sub', N, M)
            elif l == 12:
                r[rn] = add(N, M)
            elif l in (10, 11, 14, 15):
                k = {10: 'subc', 11: 'subv', 14: 'addc', 15: 'addv'}[l]
                x = r['t'] if l in (10, 14) else c(0)
                if l in (11, 15):
                    r[rn] = op2('sub', N, M) if l == 11 else add(N, M)
                else:
                    r[rn] = mk(k, N, M, x)
                r['t'] = mk(k + 't', N, M, x)
            else:
                raise Unproven(f'{pc:08X}: {w:04X} is no instruction')
        elif h == 0x1:
            store(add(N, c(4 * l)), 4, M)
        elif h == 0x5:
            r[rn] = load(add(M, c(4 * l)), 4)
        elif h == 0x8:
            if n in (0, 1):
                store(add(M, c(l << n)), 1 << n, r['r0'])
            elif n in (4, 5):
                r['r0'] = load(add(M, c(l << n - 4)), 1 << n - 4)
            elif n == 8:
                r['t'] = op2('eq', r['r0'], c(s(d, 8)))
            else:
                raise Unproven(f'{pc:08X}: {w:04X} is no instruction')
        elif h == 0xC:
            k = n & 3
            if n < 3:
                store(add(r['gbr'], c(d << k)), 1 << k, r['r0'])
            elif 4 <= n < 7:
                r['r0'] = load(add(r['gbr'], c(d << k)), 1 << k)
            elif n == 8:
                r['t'] = op2('eq', op2('and', r['r0'], c(d)), c(0))
            elif n in (9, 10, 11):
                r['r0'] = op2({9: 'and', 10: 'xor', 11: 'or'}[n], r['r0'], c(d))
            elif n >= 12:
                a = add(r['gbr'], r['r0'])
                v = load(a, 1)
                if n == 12:
                    r['t'] = op2('eq', op2('and', v, c(d)), c(0))
                else:
                    store(a, 1, op2({13: 'and', 14: 'xor', 15: 'or'}[n], v, c(d)))
            else:
                raise Unproven(f'{pc:08X}: trapa')
        elif h == 0x0:
            if l in (4, 5, 6):
                store(add(r['r0'], N), 1 << l - 4, M)
            elif l in (12, 13, 14):
                r[rn] = load(add(r['r0'], M), 1 << l - 12)
            elif l == 7:
                r['macl'] = mk('mull', N, M)
            elif l == 15:
                self_ = n == m
                y = load(N, 4)
                r[rn] = add(N, c(4))
                x = load(r[rm], 4)
                r[rm] = add(r[rm], c(4))
                assert not self_ or n == m
                hi, lo, q = r['mach'], r['macl'], r['sr']
                r['mach'], r['macl'] = mk('maclh', x, y, hi, lo, q), mk('macll', x, y, hi, lo, q)
            elif d == 0x02:                 # stc sr: what the program does to SR, and T, M and Q in it
                r[rn] = mk('srof', r['sr'], r['t'], r['q'])
            elif d in (0x12, 0x22):
                r[rn] = r['gbr' if d == 0x12 else 'vbr']
            elif d in (0x0A, 0x1A, 0x2A):
                r[rn] = r[{0x0A: 'mach', 0x1A: 'macl', 0x2A: 'pr'}[d]]
            elif d == 0x29:
                r[rn] = r['t']
            elif w == 0x0008:
                r['t'] = c(0)
            elif w == 0x0018:
                r['t'] = c(1)
            elif w == 0x0028:
                r['mach'] = r['macl'] = c(0)
            elif w == 0x0019:
                r['t'], r['q'] = c(0), c(0)
            elif w == 0x001B:
                events.append(('sleep',))
            else:
                raise Unproven(f'{pc:08X}: {w:04X} is no instruction')
        elif h == 0x4:
            one = {0x00: 'shl', 0x20: 'shl', 0x01: 'shr', 0x21: 'sar', 0x04: 'rotl', 0x05: 'rotr', 0x24: 'rotcl',
                   0x25: 'rotcr'}
            many = {0x08: ('shl', 2), 0x18: ('shl', 8), 0x28: ('shl', 16), 0x09: ('shr', 2), 0x19: ('shr', 8),
                    0x29: ('shr', 16)}
            regs_ = {0: 'mach', 1: 'macl', 2: 'pr'}
            ctl = {0: 'sr', 1: 'gbr', 2: 'vbr'}
            if d in one:
                k, x = one[d], r['t']
                r['t'] = mk('msb', N) if d in (0x00, 0x20, 0x04, 0x24) else op2('and', N, c(1))
                if k in ('shl', 'shr'):
                    r[rn] = op2(k, N, c(1))
                elif k == 'sar':
                    r[rn] = c(s(N[1], 32) >> 1) if isc(N) else mk(k, N)
                else:
                    r[rn] = mk(k, N) if k in ('rotl', 'rotr') else mk(k, N, x)
            elif d in many:
                r[rn] = op2(many[d][0], N, c(many[d][1]))
            elif d == 0x10:
                r[rn] = add(N, c(-1))
                r['t'] = op2('eq', r[rn], c(0))
            elif d in (0x11, 0x15):
                r['t'] = op2('ge' if d == 0x11 else 'gt', N, c(0))
            elif d == 0x1B:
                v = load(N, 1)
                r['t'] = op2('eq', v, c(0))
                store(N, 1, op2('or', v, c(0x80)))
            elif l == 15:
                y = load(N, 2)
                r[rn] = add(N, c(2))
                x = load(r[rm], 2)
                r[rm] = add(r[rm], c(2))
                hi, lo, q = r['mach'], r['macl'], r['sr']
                r['mach'], r['macl'] = mk('macwh', x, y, hi, lo, q), mk('macwl', x, y, hi, lo, q)
            elif l in (2, 3, 6, 7, 10, 14) and m < 3:
                name = regs_[m] if l in (2, 6, 10) else ctl[m]
                if l in (2, 3):
                    r[rn] = add(N, c(-4))
                    store(r[rn], 4, mk('srof', r['sr'], r['t'], r['q']) if name == 'sr' else r[name])
                else:
                    v = N
                    if l in (6, 7):
                        v = load(N, 4)
                        r[rn] = add(N, c(4))
                    if name == 'sr':
                        r['t'], r['q'] = op2('and', v, c(1)), mk('mq', v)
                        events.append(('sr', v))
                    r[name] = v
            else:
                raise Unproven(f'{pc:08X}: {w:04X} is no instruction')
        else:
            raise Unproven(f'{pc:08X}: {w:04X} is no instruction')

    def done(term):
        if stack:
            sp = sp_off(r['r15'])
            if sp is None:
                if slots:
                    raise Unproven('the stack pointer went elsewhere')
            else:
                for o in sorted(slots):
                    if o >= sp:             # what is under r15 is dead: an interrupt may write there any time
                        events.append(('st', 4, add(r15_0, c(o)), slots[o]))
        return Block(events, lits, r, term, pcs)

    for _ in range(MAX_STEPS):
        if pc in seen:
            return done(('goto', pc))
        seen.add(pc)
        w = img.word(pc)
        h, d = w >> 12, w & 0xFF
        if h in (0xA, 0xB):
            pcs.append(pc)
            to = pc + 4 + 2 * s(w & 0xFFF, 12)
            back = pc + 4
            if h == 0xB:
                r['pr'] = mk('ret', back)
            step(pc + 2, True, to)
            if h == 0xA or to in inline:
                pc = to
                continue
            return done(('call', mk('p', to), back))
        if w >> 8 in (0x89, 0x8B, 0x8D, 0x8F):
            pcs.append(pc)
            cond, to, on = r['t'], pc + 4 + 2 * s(d, 8), pc + 2
            if w >> 8 >= 0x8D:
                step(pc + 2, True)
                on = pc + 4
            if w >> 8 in (0x8B, 0x8F):
                to, on = on, to
            if isc(cond):
                pc = to if cond[1] else on
                continue
            return done(('br', cond, to, on))
        if h == 4 and d in (0x0B, 0x2B):
            pcs.append(pc)
            t, back = r[R[w >> 8 & 15]], pc + 4
            if d == 0x0B:
                r['pr'] = mk('ret', back)
            step(pc + 2, True)
            a = at(t)
            if a is not None and (d == 0x2B or a in inline):
                pc = a
                continue
            return done(('call', t, back) if d == 0x0B else ('jump', t))
        if h == 0 and d in (0x23, 0x03):
            pcs.append(pc)
            t, back = r[R[w >> 8 & 15]], pc + 4
            if d == 0x03:
                r['pr'] = mk('ret', back)
            step(pc + 2, True)
            if isc(t) and d == 0x23:
                pc = back + t[1] & M32
                continue
            tb = img.traced.switch_targets(pc, pc - 48) or []
            return done(('switch' if d == 0x23 else 'callswitch', t, tuple(tb), back))
        if w in (0x000B, 0x002B):
            pcs.append(pc)
            t = r['pr'] if w == 0x000B else None
            if t is None:
                step(pc + 2, True)
                return done(('rte',))
            step(pc + 2, True)
            if t[0] == 'ret':
                pc = t[1]
                continue
            return done(('return', t))
        step(pc, False)
        pc += 2
    raise Unproven('a step without an end')


class Context:
    """A function in both programs, or anything else entered from outside: its pairs of places, each with
    the registers that may differ there, and those that may when it returns. Entered with other registers that
    differ, it is another one."""

    def __init__(self, key):
        self.key, self.states, self.out, self.outp, self.callers = key, {}, set(), set(), set()
        self.reads = set()                  # the longs it reads above its own stack: its arguments there
        self.steps, self.nexts = {}, {}     # what each place does to its own stack, and where it goes on to
        self.loose = False                  # may be called from where the walk doesn't see it
        self.returns = set()                # (place in a, register that differs when it returns from there)
        self.leaks = set()                  # places in a that put an address on the stack anywhere but in r15
        self.slots = set()                  # (place in a, offset of a long on the stack that differs after it)


class Proof:
    def __init__(self, a, b, is_code, lookalikes=(), data_end=None, max_failures=200, track=False,
                 usual=None):
        """a, b: Images. is_code(address in a): whether a's bytes there are code (a pointer to them has to be
        walked, not compared). lookalikes: a's data words that look like pointers and aren't. data_end(p):
        where the data a pointer to p can reach ends, in a. usual: what leftovers() says of a against itself."""
        self.a, self.b, self.is_code, self.lookalikes = a, b, is_code, set(lookalikes)
        self.data_end = data_end
        self.usual = usual
        self.track = track                  # note what the program does with addresses as numbers (audit)
        self.contexts, self.work = {}, collections.deque()
        self.map, self.back = {}, {}        # data: a's address -> b's, and back
        self.data_done = {}                 # a's start -> (end, b's start)
        self.pointers = {}                  # a's pointer -> set of b's
        self.failures, self.max_failures = [], max_failures
        self.failed_at = set()
        self.a_seen, self.b_seen = set(), set()     # instructions walked
        self.a_lits, self.b_lits = {}, {}
        self.a_tables = {}                  # switch tables: start -> end
        self.b_tables = {}                  # b's: start -> (what the distances in it count from, the cases)
        self.pairs = set()
        self.arith = {}                     # a's place -> what it does with a moved address
        self.assumed = collections.defaultdict(set)
        self.lit_blocks = []
        self.cache = {}

    # --- promises

    def fail(self, where, why):
        if (where, why) not in self.failed_at:
            self.failed_at.add((where, why))
            self.failures.append((where, why))

    def pointer(self, p, q, frm):
        """p in a and q in b have to be the same thing."""
        if q in self.pointers.setdefault(p, set()):
            return
        self.pointers[p].add(q)
        if self.is_code(p):
            self.enter(p, q)
        else:
            self.data(p, q, frm)

    def data(self, p, q, frm):
        a, b = self.a, self.b
        end = self.data_end(p)
        x = p
        while x < end:
            y = q + x - p
            if self.map.get(x, y) != y:
                return self.fail(frm, f'data {x:08X} is at {self.map[x]:08X} and at {y:08X}')
            if self.back.get(y, x) != x:
                return self.fail(frm, f'data {self.back[y]:08X} and {x:08X} are both at {y:08X}')
            if x in self.map and x % 4 == 0 and all(x + i in self.map for i in range(4)):
                x += 4
                continue
            if not b.inside(y):
                return self.fail(frm, f'data {x:08X}: {y:08X} is past the end')
            if x % 4 == 0 and x + 4 <= end and b.inside(y, 4) and x not in self.lookalikes:
                v, w = a.long(x), struct.unpack_from('>I', b.data, y - b.base)[0]
                pv, pw = a.value(v), b.value(w)
                if pv[0] != 'c':
                    if y % 4 or pw[0] == 'c' or (v ^ w) & 0x20000000:
                        return self.fail(frm, f'data {x:08X}: pointer {v:08X} became {w:08X} at {y:08X}')
                    for i in range(4):
                        self.map[x + i], self.back[y + i] = y + i, x + i
                    self.pointer(at(pv), at(pw), f'data {x:08X}')
                    x += 4
                    continue
                if y % 4 == 0 and (pw[0] != 'c' or pw[1] != w):     # a variable's address, which may have moved
                    if pw is not pv:
                        return self.fail(frm, f'data {x:08X}: {v:08X} became {w:08X} at {y:08X}: {show(pw)}')
                    for i in range(4):
                        self.map[x + i], self.back[y + i] = y + i, x + i
                    x += 4
                    continue
            if a.data[x - a.base] != b.data[y - b.base]:
                return self.fail(frm, f'data {x:08X}: {a.data[x - a.base]:02X} became '
                                      f'{b.data[y - b.base]:02X} at {y:08X}')
            self.map[x], self.back[y] = y, x
            x += 1
        self.data_done[p] = (end, q)

    def enter(self, p, q, differ=frozenset(), ptrs=frozenset(), caller=None):
        differ = frozenset(o for o in differ if type(o) is not int and o != 'pr')
        key = p, q, differ
        k = self.contexts.get(key)
        if k is None:
            k = self.contexts[key] = Context(key)
        if caller:
            k.callers.add(caller)
        else:
            k.loose = True
        self.reach(k, (p, q), differ, ptrs - {'pr'}, None, 0)
        return k

    def reach(self, k, pair, differ, ptrs, known, depth):
        """differ: registers, and offsets of longs on the stack from r15 at the function's start. depth: r15's
        own (None: not known)."""
        known = known or ({}, {})
        old = k.states.get(pair)
        if old is not None:
            d0, p0, k0, depth0 = old
            if depth != depth0:
                depth = None
            known = tuple({r: v for r, v in x.items() if y.get(r) is v} for x, y in zip(k0, known))
            differ, ptrs = differ | d0, ptrs | p0
            if (differ, ptrs, known, depth) == old:
                return
        k.states[pair] = (frozenset(differ), frozenset(ptrs), known, depth)
        self.work.append((k.key, pair))

    # --- are two formulas the same

    def same(self, x, y, frm):
        """Collects the pointer pairs that make x and y the same; None if nothing does."""
        out, stack, seen = [], [(x, y)], set()
        while stack:
            x, y = stack.pop()
            if (x, y) in seen:
                continue
            seen.add((x, y))
            if x is y and not self.has_p(x):
                continue
            p, q = at(x), at(y)
            if p is not None and q is not None:
                hx = x[0] == 'add' and x[2][1] & 0x20000000
                hy = y[0] == 'add' and y[2][1] & 0x20000000
                if bool(hx) != bool(hy):
                    return None
                if x[0] == y[0] == 'add' and x[2] is y[2]:
                    p, q = x[1][1], y[1][1]
                out.append((p, q))
                continue
            if x[0] != y[0] or len(x) != len(y):
                return None
            if x[0] in ('c', 'x', 'r', 'rp', 'ev', 'p'):
                if x is not y:
                    return None
                continue
            if x[0] == 'ret':
                out.append(('ret', x[1], y[1]))
                continue
            stack.extend(zip(x[1:], y[1:]))
        return out

    _hp = {}

    def has_p(self, x):
        if x[0] in ('p', 'ret'):
            return True
        if x[0] in ('c', 'x', 'r', 'rp', 'ev'):
            return False
        v = self._hp.get(x)
        if v is None:
            v = self._hp[x] = any(self.has_p(k) for k in x[1:])
        return v

    def moved(self, x):
        """Whether a formula's value is an address in the program, so may be another number in b."""
        if x[0] in ('p', 'rp', 'ret'):
            return True
        if x[0] == 'add':
            return self.moved(x[1]) or self.moved(x[2])
        return False

    def as_number(self, x, pc):
        """Notes operations on a moved address other than adding to it: they may see that it moved."""
        todo, seen = [x], set()
        while todo:
            x = todo.pop()
            if x in seen:
                continue
            seen.add(x)
            if x[0] in ('c', 'x', 'r', 'rp', 'ev', 'p', 'ret'):
                continue
            if x[0] != 'add':
                bad = [k for k in x[1:] if self.moved(k)]
                if bad:
                    self.arith.setdefault((pc, x[0]), x)
            elif self.moved(x[1]) and self.moved(x[2]):
                self.arith.setdefault((pc, 'add'), x)
            todo.extend(k for k in x[1:])

    # --- a step

    def start_regs(self, side, differ, ptrs, known):
        out = {}
        for r in REGS:
            if r in differ:
                out[r] = known[side].get(r) or mk('x', side, r)
            else:
                out[r] = mk('rp' if r in ptrs else 'r', r)
        return out

    def step(self, key, pair):
        k = self.contexts[key]
        differ, ptrs, known, depth = k.states[pair]
        pa, pb = pair
        frm = f'{pa:08X}/{pb:08X}'
        ra, rb = (self.start_regs(i, differ, ptrs, known) for i in (0, 1))
        slots = {o for o in differ if type(o) is int}
        if slots and depth is None:
            return self.fail(frm, 'something on the stack differs, and where the stack is isn\'t known')
        bad = frozenset(o - depth for o in slots)
        first = None
        for stack, inl in self.ways(pa, pb, ra, rb):
            try:
                x, y = run(self.a, pa, ra, stack, inl, 0, bad), run(self.b, pb, rb, stack, inl, 1, bad)
                made, wrote, fixed = self.match(x, y, ra['r15'])
            except Unproven as e:
                first = first or str(e)
                continue
            if stack:
                self.assumed['stack'].add(pa)
            break
        else:
            return self.fail(frm, first)
        self.pairs.add(pair)
        self.a_seen.update(x.pcs)
        self.b_seen.update(y.pcs)
        self.a_lits.update(x.lits)
        self.b_lits.update(y.lits)
        self.lit_blocks.append((pa, x.lits, y.lits))
        table = self.switch_table(x, y)
        for p in made:
            if p != table:
                self.pointer(*p, frm)
        if self.track:
            for e in x.events:
                for n in e[2:] if e[0] != 'sleep' else ():
                    self.as_number(n, pa)
            if x.term[0] in ('br', 'switch', 'callswitch'):
                self.as_number(x.term[1], pa)
        # what differs after it
        now, nowp, kn = set(), set(), ({}, {})
        for r in REGS:
            m = self.same(x.regs[r], y.regs[r], frm)
            if m and table in m:            # nothing may read the table through what is left of its address
                now.add(r)
                continue
            if m is None or r == 'pr' and any(p[0] == 'ret' for p in m) and x.term[0] != 'call':
                now.add(r)
                for i, n in enumerate((x.regs[r], y.regs[r])):
                    if n[0] in ('c', 'p', 'ret'):
                        kn[i][r] = n
                continue
            for p in m:
                if p[0] != 'ret' and p != table:
                    self.pointer(*p, frm)
            if self.track:
                if self.moved(x.regs[r]):
                    nowp.add(r)
                self.as_number(x.regs[r], pa)
        if 'r15' in now:
            return self.fail(frm, 'the stack pointers differ')
        if depth is not None:
            self.note_reads(k, {depth + o for e in x.events if e[0] == 'ld'
                                for o in [offset(e[2], ra['r15'])] if o is not None})
        self.follow_written(k, pair, x, ra['r15'], depth)
        if any(offset(n, ra['r15']) is not None for n in
               [x.regs[r] for r in REGS if r != 'r15'] + [e[3] for e in x.events if e[0] == 'st']):
            k.leaks.add(pa)
        sp = offset(x.regs['r15'], ra['r15'])
        now_depth = None if sp is None or depth is None else depth + sp
        slots = (bad - fixed) | wrote
        if slots:
            if now_depth is None:
                return self.fail(frm, 'something on the stack differs, and where the stack is isn\'t known')
            self.assumed['stack garbage'].add(pa)
            now |= {o + depth for o in slots if o >= sp}     # under r15 is dead: interrupts write there
            k.slots |= {(pa, o) for o in now if type(o) is int}
        self.follow(k, pair, x, y, frozenset(now), frozenset(nowp), kn, now_depth)

    def follow_written(self, k, pair, x, r15, depth):
        """Keeps, for the audit in solve, what each function has written of its own stack: reading more than that
        is reading what an earlier call left there, which can be a return address."""
        if depth is None:
            return
        does = []
        for e in x.events:
            if e[0] in ('ld', 'st'):
                o = offset(e[2], r15)
                if o is not None:
                    does.append((e[0], depth + o, e[1]))
        given = x.term[0] in ('call', 'callswitch') and [
            depth + o for n in REGS if n != 'r15' for o in [offset(x.regs[n], r15)] if o is not None]
        k.steps[pair] = does, given or []

    def left_over(self):
        """Places in a where a function reads a part of its own stack that some path to it hasn't written:
        (where, offset). What it finds there an earlier call left, and an interrupt may change."""
        out = set()
        for k in self.contexts.values():
            have, work = {k.key[:2]: frozenset()}, [k.key[:2]]
            while work:
                pair = work.pop()
                done = set(have[pair])
                does, given = k.steps.get(pair, ((), ()))
                for kind, o, n in does:
                    cells = set(range(o, o + n))
                    if kind == 'st':
                        done |= cells
                    elif min(cells) < 0 and not cells <= done:
                        out.add((pair[0], o))
                for g in given:             # a callee was given its address: it may fill it in
                    done |= set(range(g, 0))
                for to in k.nexts.get(pair, ()):
                    now = frozenset(done) if to not in have else have[to] & done
                    if have.get(to) != now:
                        have[to] = now
                        work.append(to)
        return out

    def switch_table(self, x, y):
        """A switch's table holds distances to its cases, which change when code moves. The cases are paired one
        by one instead (follow), and the table stands for nothing else."""
        if x.term[0] not in ('switch', 'callswitch') or x.term[1][0] != 'ev':
            return None
        n = x.term[1][1] - 1
        e, f = ([e for e in k.events if e[0] == 'ld'][n] for k in (x, y))
        p, q = ([k for k in e[2][1:] if k[0] == 'p'] if e[2][0] == 'add' else [] for e in (e, f))
        if len(p) != 1 or len(q) != 1 or e[1] != 2:
            raise Unproven('a switch that is not read from a table')
        p, q = p[0][1], q[0][1]
        self.a_tables[p] = p + 2 * len(x.term[2])
        self.b_tables[q] = y.term[3], y.term[2][:len(x.term[2])]
        return p, q

    def ways(self, pa, pb, ra, rb):
        """How to run the step: as it is; with pushes and pops inside it taken out; then the same with the
        calls it ends in walked into, for code that was a call in one and is in place in the other."""
        yield False, ()
        yield True, ()
        inl = set()
        for _ in range(4):
            new = set()
            for img, p, r in ((self.a, pa, ra), (self.b, pb, rb)):
                try:
                    t = run(img, p, r, True, inl).term
                except Unproven:
                    continue
                if t[0] == 'call' and at(t[1]) is not None:
                    new.add(at(t[1]))
            if not new - inl:
                return
            inl |= new
            yield True, frozenset(inl)

    def match(self, x, y, r15):
        """Raises unless the two did the same. Returns the pairs of addresses that takes, and the longs on the
        stack (offsets from r15) written with a value that differs, and with one that doesn't. A register
        that differs may be saved there and restored: whatever reads it back gets one that differs."""
        made, wrote, fixed = [], set(), set()

        def need(m, why):
            if m is None or any(p[0] == 'ret' for p in m):
                raise Unproven(why)
            made.extend(m)

        for i, (e, f) in enumerate(zip(x.events, y.events)):
            if e[:2] != f[:2] and e[0] != 'sr':
                raise Unproven(f'access {i + 1}: {show(e)} became {show(f)}')
            if e[0] == 'st' and e[1] == 4:
                o = offset(e[2], r15)
                if o is not None and offset(f[2], r15) == o:
                    m = self.same(e[3], f[3], '')
                    if m is None or any(p[0] == 'ret' for p in m):
                        wrote.add(o)
                        fixed.discard(o)
                        continue
                    wrote.discard(o)
                    fixed.add(o)
            if e[0] == 'ld' and wrote:
                o = offset(e[2], r15)
                if o is not None and any(o < k + 4 and k < o + e[1] for k in wrote):
                    raise Unproven('reads back a long on the stack that differs')
            for u, v in zip(e[2:] if e[0] != 'sr' else e[1:], f[2:] if f[0] != 'sr' else f[1:]):
                need(self.same(u, v, ''), f'access {i + 1}: {show(e)} became {show(f)}')
        if len(x.events) != len(y.events):
            raise Unproven(f'{len(x.events)} memory accesses became {len(y.events)}')
        s_, t = x.term, y.term
        if s_[0] != t[0]:
            raise Unproven(f'{s_[0]} became {t[0]}')
        if s_[0] in ('br', 'call', 'jump', 'return', 'switch', 'callswitch'):
            u, v = s_[1], t[1]
            if s_[0] == 'jump' or s_[0] == 'call' or s_[0] == 'return':
                need(self.same(u, v, ''), f'{s_[0]} to {show(u)} became {show(v)}')
            else:
                need(self.same(u, v, ''), f'branch on {show(u)} became {show(v)}')
        # (where a's table ends is known; b's may seem to run on into what follows it now)
        if s_[0] in ('switch', 'callswitch') and (len(s_[2]) > len(t[2]) or not s_[2]):
            raise Unproven(f'a switch of {len(s_[2])} became one of {len(t[2])}')
        return made, wrote, fixed

    def follow(self, k, pair, x, y, now, nowp, kn, depth):
        t, u = x.term, y.term
        k.nexts[pair] = []

        def go(p, q):
            k.nexts[pair].append((p, q))
            self.reach(k, (p, q), now, nowp, kn, depth)

        if t[0] == 'br':
            go(t[2], u[2])
            go(t[3], u[3])
        elif t[0] == 'goto':
            go(t[1], u[1])
        elif t[0] == 'switch':
            for p, q in zip(t[2], u[2]):
                go(p, q)
        elif t[0] in ('call', 'callswitch'):
            tos = [(at(t[1]), at(u[1]))] if t[0] == 'call' else list(zip(t[2], u[2]))
            after, afterp = set(), set()
            for p, q in tos:
                if p is None:               # the main program's code, or through a pointer in memory
                    if now - {'pr'}:        # it might use what differs
                        self.fail(f'{pair[0]:08X}/{pair[1]:08X}', f'calls {show(t[1])} with '
                                  f'{", ".join(sorted(map(place, now - {"pr"})))} not the same')
                    after |= now
                    afterp |= nowp
                else:
                    e = self.enter(p, q, now, nowp, (k.key, pair))
                    after |= e.out
                    afterp |= e.outp
                    # the caller's own longs on the stack stay as they are, if the callee doesn't read them
                    mine = {o for o in now if type(o) is int}
                    after |= mine
                    if depth is None:
                        if e.reads and mine:
                            self.fail(f'{pair[0]:08X}/{pair[1]:08X}', 'an argument on the stack may differ')
                    else:
                        if any(o < d + 4 and d < o + 4 for o in mine for d in (depth + a for a in e.reads)):
                            self.fail(f'{pair[0]:08X}/{pair[1]:08X}', 'an argument on the stack differs')
                        self.note_reads(k, {depth + a for a in e.reads})
            k.nexts[pair].append((t[-1], u[-1]))
            self.reach(k, (t[-1], u[-1]), frozenset(after), frozenset(afterp), None, depth)
        elif t[0] in ('return', 'jump', 'rte'):
            if t[0] == 'jump' and now:      # (with pr: it comes back to somewhere else)
                self.fail(f'{pair[0]:08X}/{pair[1]:08X}', f'jumps to {show(t[1])} with '
                          f'{", ".join(sorted(map(place, now)))} not the same')
            if any(type(o) is int and o >= 0 for o in now):
                self.fail(f'{pair[0]:08X}/{pair[1]:08X}', 'its caller\'s stack differs when it returns')
            now = {o for o in now if type(o) is not int}
            k.returns |= {(pair[0], r) for r in now}
            if not now <= k.out or not nowp <= k.outp:
                k.out |= now
                k.outp |= nowp
                self.work.extend(k.callers)

    def note_reads(self, k, offsets):
        new = {o for o in offsets if o >= 0} - k.reads
        if new:
            k.reads |= new
            self.work.extend(k.callers)

    def solve(self):
        while self.work and len(self.failures) < self.max_failures:
            key, pair = self.work.popleft()
            self.step(key, pair)
        self.check_written_literals()
        self.check_leftovers()
        return not self.failures

    def leftovers(self):
        """What differs where the walk can't see who might look: (place in a, register) when a function returns
        that may be called through a pointer or by the main program, and (place in a, stack offset) in a function
        that hands out addresses on its stack."""
        out = set()
        for k in self.contexts.values():
            if k.loose:
                out |= k.returns
            if k.leaks:
                out |= k.slots
        return out

    def check_leftovers(self):
        """a against itself has some: a switch leaves a distance from its table in a register, which is another
        number once the code moves. Nothing else may differ there."""
        if self.usual is not None:
            for where, what in sorted(self.leftovers() - self.usual, key=str):
                self.fail(f'{where:08X}', f'{place(what)} differs, and code the proof can\'t see from here may use it')

    def check_written_literals(self):
        """A literal the program (or the rest of the game) also reaches by address may be written: the two
        have to be reading the same one."""
        for pa, la, lb in self.lit_blocks:
            a, b = {x for x, _ in la}, {x for x, _ in lb}
            for x in a:
                if x in self.map and self.map[x] not in b:
                    self.fail(f'{pa:08X}', f'the literal at {x:08X} is {self.map[x]:08X} by address')
            for y in b:
                if y in self.back and self.back[y] not in a:
                    self.fail(f'{pa:08X}', f'the literal at {y:08X} is {self.back[y]:08X} by address')


def place(o):
    return f'the long on the stack at {o}' if type(o) is int else o


def show(n, deep=6):
    if not deep:
        return '...'
    deep -= 1
    if not isinstance(n, tuple):
        return str(n)
    if n[0] == 'c':
        return f'{n[1]:X}'
    if n[0] == 'p':
        return f'&{n[1]:08X}'
    if n[0] in ('r', 'rp'):
        return n[1]
    if n[0] == 'x':
        return f'{n[2]}(differs)'
    if n[0] == 'ev':
        return f'load{n[1]}'
    if n[0] == 'ld':
        return f'read{8 * n[1]} [{show(n[2], deep)}]'
    if n[0] == 'st':
        return f'write{8 * n[1]} [{show(n[2], deep)}] = {show(n[3], deep)}'
    if n[0] == 'add':
        return f'{show(n[1], deep)}+{show(n[2], deep)}'
    return f'{n[0]}({", ".join(show(k, deep) for k in n[1:])})'
