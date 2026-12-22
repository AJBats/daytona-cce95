"""Breaks the race program on purpose and checks that the proof notices (driving_test.py --break).

A break is one flipped bit. The proof of the before against itself says which steps run which instruction,
so for a break only those steps are taken again: a step that fails has caught it. One that comes out exactly
as it did hasn't: the program with that bit flipped does the same, as far as the proof can see. A step that
comes out some other way (a branch that goes somewhere new) is walked on from there, and the whole proof is
taken again if that finds nothing.
"""
import collections

from proof import prove, race


class Caught(Exception):
    pass


class Elsewhere(Exception):
    pass


class Steps:
    """The before proven against itself, and what takes one of its steps again with a bit flipped."""

    def __init__(self):
        self.old, _ = race.before()
        self.p = p = race.prove(self.old, race.before_labels())
        assert not p.failures, p.failures[:3]
        self.at = collections.defaultdict(list)     # an instruction, or a literal: the steps that use it
        self.was = {}
        self.data = {x for x in p.map}
        self.tables = {x for s, e in p.a_tables.items() for x in range(s, e)}
        step, now = p.step, []
        record = self.record = []
        run = prove.run

        def noting(img, *args, **kw):
            out = run(img, *args, **kw)
            record.append(out)
            return out
        prove.run = noting
        p.fail = lambda where, why: now.append((where, why))
        for key, k in p.contexts.items():
            for pair in k.states:
                record.clear()
                step(key, pair)
                used = {x for b in record for x in b.pcs} | {x for b in record for x, _ in b.lits}
                self.was[key, pair] = [sorted(b.lits) for b in record[1:2]]
                for x in used:
                    self.at[x].append((key, pair))
        assert not now and not p.work, 'the proof isn\'t at rest'
        # From here on nothing may be added to it
        p.fail = self.caught
        self.pointer, self.reach, self.enter = p.pointer, p.reach, p.enter
        p.pointer, p.reach, p.enter = self.same_pointer, self.same_reach, self.same_enter
        p.note_reads = self.same_reads
        p.lit_blocks = _Nothing()

    def caught(self, where, why):
        raise Caught(f'{where}: {why}')

    def same_pointer(self, a, b, frm):
        if b not in self.p.pointers.get(a, ()):
            raise Elsewhere

    def same_reach(self, k, pair, *how):
        n, was = len(self.p.work), k.states.get(pair)
        self.reach(k, pair, *how)
        if len(self.p.work) != n:
            if was is None:
                del k.states[pair]
            else:
                k.states[pair] = was
            raise Elsewhere

    def same_enter(self, a, b, differ=frozenset(), ptrs=frozenset(), caller=None):
        key = a, b, frozenset(o for o in differ if type(o) is not int and o != 'pr')
        k = self.p.contexts.get(key)
        if k is None or caller and caller not in k.callers:
            raise Elsewhere
        return k

    def same_reads(self, k, offsets):
        if {o for o in offsets if o >= 0} - k.reads:
            raise Elsewhere

    def in_pointer(self, byte):
        word = byte & ~3
        return self.p.a.inside(word, 4) and self.p.a.value(self.p.a.long(word))[0] != 'c'

    def whole(self, data):
        """The whole proof, with the broken program."""
        prove_run, prove.run = prove.run, _run
        try:
            p = race.prove(data, race.before_labels(), stop=1)
        finally:
            prove.run = prove_run
        if not p.failures and self.p.a_seen - p.a_seen:
            return f'{min(self.p.a_seen - p.a_seen):08X} is never compared'
        return f'{p.failures[0][0]}: {p.failures[0][1]}' if p.failures else None

    def onward(self, data, key, pair, steps=400):
        """Walks on from one place with the broken program: why it fails, if it soon does."""
        p = race.Proof(self.p.a, prove.Image(data, race.BASE, race.tables(data)), self.p.is_code,
                       self.p.lookalikes, self.p.data_end, max_failures=1)
        k = p.contexts[key] = prove.Context(key)
        self.reach.__func__(p, k, pair, *self.p.contexts[key].states[pair])
        while p.work and not p.failures and steps:
            steps -= 1
            p.step(*p.work.popleft())
        return f'{p.failures[0][0]}: {p.failures[0][1]}' if p.failures else None

    def flip(self, address, bit):
        """What the proof says about the before with one bit flipped in the word at an address: why it fails, or
        None if it holds."""
        data = bytearray(self.old)
        o = address - race.BASE
        data[o:o + 2] = (int.from_bytes(data[o:o + 2], 'big') ^ 1 << bit).to_bytes(2, 'big')
        byte = address + (bit < 8)
        if byte in self.data and not self.in_pointer(byte):
            return f'data {byte:08X}: {self.old[byte - race.BASE]:02X} became {data[byte - race.BASE]:02X}'
        if byte in self.data or address in self.tables:
            return self.whole(bytes(data))
        steps = self.at.get(address, []) + (self.at.get(address - 2, []) if address % 4 else [])
        p, good = self.p, self.p.b
        p.b = prove.Image(bytes(data), race.BASE, race.tables(bytes(data)))
        try:
            for key, pair in steps:
                k = p.contexts[key]
                before = k.states[pair], set(k.out), set(k.outp), k.nexts[pair], k.steps.get(pair), \
                    set(k.returns)
                self.record.clear()
                try:
                    p.step(key, pair)
                    if k.out != before[1] or k.outp != before[2] or k.nexts[pair] != before[3] or \
                            k.returns != before[5] or \
                            [sorted(b.lits) for b in self.record[1:2]] != self.was[key, pair]:
                        raise Elsewhere
                finally:
                    k.out, k.outp, k.nexts[pair] = before[1:4]
                    k.returns = before[5]
                    if before[4] is not None:
                        k.steps[pair] = before[4]
                    while p.work:
                        p.work.pop()
        except Caught as e:
            return str(e)
        except Elsewhere:
            return self.onward(bytes(data), key, pair) or self.whole(bytes(data))
        finally:
            p.b = good
        return None


_run = prove.run


class _Nothing(list):
    def append(self, x):
        pass


_steps = None


def start():
    global _steps
    _steps = Steps()


def flips(job):
    """[(address, bit)] -> [(address, bit, why it fails or None)]"""
    return [(a, b, _steps.flip(a, b)) for a, b in job]
