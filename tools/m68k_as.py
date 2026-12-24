"""An assembler for the sound CPU's program (a 68000), for tools/build_sound.py.

It reads what the GNU assembler for the 68000 reads (--register-prefix-optional): the source needs no more tools than Python on
the PC, and with binutils for the 68000 at hand the two can be compared (build_sound.py --check). One instruction,
label or directive a line, comments in /* */. Directives: .include, .global (skipped), .set name, value, .byte, .2byte, .4byte,
.space n[, fill], .ascii, .asciz, .balign n. Numbers in decimal or 0x hex; a value may be a sum: label + 4, a - b.

An instruction is as long as it's written: branches are .s (one word) or .w (two), 0x0(a4) keeps its zero,
and an address has .w or .l after it. A branch that doesn't reach is an error, never lengthened.
"""
import os
import re

SIZE = {'b': 0, 'w': 1, 'l': 2}                  # size field for most instructions
MOVE_SIZE = {'b': 1, 'w': 3, 'l': 2}             # size field of move
COND = {'ra': 0, 'sr': 1, 'hi': 2, 'ls': 3, 'cc': 4, 'hs': 4, 'cs': 5, 'lo': 5, 'ne': 6, 'eq': 7,
        'vc': 8, 'vs': 9, 'pl': 10, 'mi': 11, 'ge': 12, 'lt': 13, 'gt': 14, 'le': 15}
SCC = {'t': 0, 'f': 1, **{k: v for k, v in COND.items() if k not in ('ra', 'sr')}}
PLAIN = {'rts': 0x4E75, 'nop': 0x4E71, 'rte': 0x4E73, 'rtr': 0x4E77, 'reset': 0x4E70}
IMMEDIATE = {'ori': 0x0000, 'andi': 0x0200, 'subi': 0x0400, 'addi': 0x0600, 'eori': 0x0A00, 'cmpi': 0x0C00}
BITS = {'btst': 0, 'bchg': 1, 'bclr': 2, 'bset': 3}
TWO = {'or': 0x8000, 'sub': 0x9000, 'cmp': 0xB000, 'and': 0xC000, 'add': 0xD000}
ONE = {'negx': 0x4000, 'clr': 0x4200, 'neg': 0x4400, 'not': 0x4600, 'tst': 0x4A00}
SHIFTS = {'as': 0, 'ls': 1, 'rox': 2, 'ro': 3}


class Error(Exception):
    pass


def word(v):
    return (v & 0xFFFF).to_bytes(2, 'big')


def value(text, labels):
    """What a sum of numbers and labels comes to. Without labels (the first pass) an unknown one is 0."""
    total, sign = 0, 1
    for part in re.findall(r'[+-]|[^\s+-]+', text):
        if part in '+-':
            sign = -sign if part == '-' else sign
            continue
        if re.fullmatch(r'0x[0-9A-Fa-f]+|\d+', part):
            v = int(part, 0)
        elif labels is None:
            v = 0
        elif part in labels:
            v = labels[part]
        else:
            raise Error(f'no label {part}')
        total, sign = total + sign * v, 1
    return total


def register(text):
    text = {'sp': 'a7'}.get(text, text)
    return ('da'.index(text[0]), int(text[1])) if re.fullmatch(r'[da][0-7]', text) else None


def fits(v, low, high, what):
    if not low <= v < high:
        raise Error(f'{what}: {v:#x} does not fit')
    return v


def operand(text, size, at, labels):
    """Mode, register and the words that follow, for an operand whose first following word is at `at`."""
    if r := register(text):
        return r[0], r[1], b''
    if text.startswith('#'):
        v = value(text[1:], labels)
        if size == 'l':
            return 7, 4, (fits(v, -1 << 31, 1 << 32, text) & 0xFFFFFFFF).to_bytes(4, 'big')
        top = 0x100 if size == 'b' else 0x10000
        v = fits(v, -top // 2, top, text) & (top - 1)
        return 7, 4, word(v)
    if m := re.fullmatch(r'(-?)\((a[0-7]|sp)\)(\+?)', text):
        return (4 if m[1] else 3 if m[3] else 2), register(m[2])[1], b''
    if m := re.fullmatch(r'(.*)\((a[0-7]|sp|pc),([da][0-7])\.([wl])\)', text):
        d = value(m[1] or '0', labels)
        x, n = register(m[3])
        if m[2] == 'pc':
            d = d - at if labels is not None else 0
        ext = x << 15 | n << 12 | (m[4] == 'l') << 11 | fits(d, -0x80, 0x80, text) & 0xFF
        return (7, 3, word(ext)) if m[2] == 'pc' else (6, register(m[2])[1], word(ext))
    if m := re.fullmatch(r'(.+)\((a[0-7]|sp|pc)\)', text):
        d = value(m[1], labels)
        if m[2] == 'pc':
            return 7, 2, word(fits(d - at if labels is not None else 0, -0x8000, 0x8000, text))
        return 5, register(m[2])[1], word(fits(d, -0x8000, 0x8000, text))
    if m := re.fullmatch(r'(.+)\.w', text):
        v = value(m[1], labels)
        if not (0 <= v < 0x8000 or 0xFFFF8000 <= v < 1 << 32):
            raise Error(f'{text}: {v:#x} is out of .w')
        return 7, 0, word(v)
    if m := re.fullmatch(r'(.+)\.l', text):
        return 7, 1, (value(m[1], labels) & 0xFFFFFFFF).to_bytes(4, 'big')
    raise Error(f'bad operand {text}')


def register_mask(text, reverse):
    mask = 0
    for part in text.split('/'):
        first, _, last = part.partition('-')
        (x, a), (_, b) = register(first), register(last or first)
        for n in range(a, b + 1):
            bit = x * 8 + n
            mask |= 1 << (15 - bit if reverse else bit)
    return word(mask)


def instruction(at, line, labels):
    """The bytes of one instruction at `at`; labels None is the first pass, which only wants the length."""
    op, _, rest = line.partition(' ')
    a = [x.replace(' ', '') for x in re.split(r',(?![^(]*\))', rest)] if rest.strip() else []
    base, _, size = op.partition('.')

    def ea(text, size, skip=0):
        return operand(text, size, at + 2 + skip, labels)

    if op in PLAIN:
        return word(PLAIN[op])
    if base[0] == 'b' and base[1:] in {**COND}:
        if labels is None:
            return bytes(2 if size == 's' else 4)
        d = value(a[0], labels) - (at + 2)
        code = 0x6000 | COND[base[1:]] << 8
        if size == 's':
            if d == 0:
                raise Error(f'{line}: a short branch cannot go to the next instruction')
            return word(code | fits(d, -0x80, 0x80, line) & 0xFF)
        return word(code) + word(fits(d, -0x8000, 0x8000, line))
    if base == 'dbra':
        d = 0 if labels is None else value(a[1], labels) - (at + 2)
        return word(0x51C8 | register(a[0])[1]) + word(fits(d, -0x8000, 0x8000, line))
    if base == 'moveq':
        return word(0x7000 | register(a[1])[1] << 9 | fits(value(a[0][1:], labels), -0x80, 0x80, line) & 0xFF)
    if base in ('lea', 'pea', 'jmp', 'jsr'):
        m, r, ext = ea(a[0], 'l')
        code = {'lea': 0x41C0, 'pea': 0x4840, 'jmp': 0x4EC0, 'jsr': 0x4E80}[base]
        return word(code | (register(a[1])[1] << 9 if base == 'lea' else 0) | m << 3 | r) + ext
    if base == 'swap':
        return word(0x4840 | register(a[0])[1])
    if base == 'ext':
        return word({'w': 0x4880, 'l': 0x48C0}[size] | register(a[0])[1])
    if base == 'movem':
        to_memory = '(' not in a[0] and not a[0].endswith(('.w', '.l'))
        regs, place = a if to_memory else a[::-1]
        m, r, ext = ea(place, size, 2)
        return word((0x4880 if to_memory else 0x4C80) | (size == 'l') << 6 | m << 3 | r) + register_mask(regs, m == 4) + ext
    if base in ('move', 'movea') and 'sr' in a:
        m, r, ext = ea(a[1] if a[0] == 'sr' else a[0], 'w')
        return word((0x40C0 if a[0] == 'sr' else 0x46C0) | m << 3 | r) + ext
    if base in ('move', 'movea'):
        sm, sr, sext = ea(a[0], size)
        dm, dr, dext = ea(a[1], size, len(sext))
        if (dm == 1) != (base == 'movea'):
            raise Error(f'{line}: movea is for address registers, and only for them')
        return word(MOVE_SIZE[size] << 12 | dr << 9 | dm << 6 | sm << 3 | sr) + sext + dext
    if base in IMMEDIATE:
        _, _, imm = ea(a[0], size)
        if a[1] in ('ccr', 'sr'):
            return word(IMMEDIATE[base] | (0x7C if a[1] == 'sr' else 0x3C)) + imm
        m, r, ext = ea(a[1], size, len(imm))
        return word(IMMEDIATE[base] | SIZE[size] << 6 | m << 3 | r) + imm + ext
    if base in ('addq', 'subq'):
        v = fits(value(a[0][1:], labels), 1, 9, line)
        m, r, ext = ea(a[1], size)
        return word((0x5000 if base == 'addq' else 0x5100) | (v & 7) << 9 | SIZE[size] << 6 | m << 3 | r) + ext
    if base in BITS:
        if a[0].startswith('#'):
            m, r, ext = ea(a[1], 'b', 2)
            return word(0x0800 | BITS[base] << 6 | m << 3 | r) + word(value(a[0][1:], labels) & 0xFF) + ext
        m, r, ext = ea(a[1], 'b')
        return word(0x0100 | register(a[0])[1] << 9 | BITS[base] << 6 | m << 3 | r) + ext
    if base in ('adda', 'suba', 'cmpa'):
        m, r, ext = ea(a[0], size)
        code = {'suba': 0x9000, 'cmpa': 0xB000, 'adda': 0xD000}[base]
        return word(code | register(a[1])[1] << 9 | (0xC0 if size == 'w' else 0x1C0) | m << 3 | r) + ext
    if base in ('addx', 'subx') and register(a[0]) and register(a[0])[0] == 0:
        return word((0xD100 if base == 'addx' else 0x9100) | register(a[1])[1] << 9 | SIZE[size] << 6 | register(a[0])[1])
    if base == 'eor':
        m, r, ext = ea(a[1], size)
        return word(0xB100 | register(a[0])[1] << 9 | SIZE[size] << 6 | m << 3 | r) + ext
    if base in TWO:
        to = register(a[1])
        if to and to[0] == 0:
            m, r, ext = ea(a[0], size)
            return word(TWO[base] | to[1] << 9 | SIZE[size] << 6 | m << 3 | r) + ext
        if to or base == 'cmp':
            raise Error(f'{line}: say {base}a')
        m, r, ext = ea(a[1], size)
        return word(TWO[base] | register(a[0])[1] << 9 | 0x100 | SIZE[size] << 6 | m << 3 | r) + ext
    if base in ('muls', 'mulu', 'divs', 'divu'):
        m, r, ext = ea(a[0], 'w')
        code = {'mulu': 0xC0C0, 'muls': 0xC1C0, 'divu': 0x80C0, 'divs': 0x81C0}[base]
        return word(code | register(a[1])[1] << 9 | m << 3 | r) + ext
    if base[:-1] in SHIFTS and base[-1] in 'lr' and len(a) == 2:
        left = (base[-1] == 'l') << 8
        kind = SHIFTS[base[:-1]] << 3
        if a[0].startswith('#'):
            count = fits(value(a[0][1:], labels), 1, 9, line) & 7
        else:
            count, kind = register(a[0])[1], kind | 0x20
        return word(0xE000 | count << 9 | left | SIZE[size] << 6 | kind | register(a[1])[1])
    if base in ONE:
        m, r, ext = ea(a[0], size)
        return word(ONE[base] | SIZE[size] << 6 | m << 3 | r) + ext
    if base[0] == 's' and base[1:] in SCC and len(a) == 1:
        m, r, ext = ea(a[0], 'b')
        return word(0x50C0 | SCC[base[1:]] << 8 | m << 3 | r) + ext
    raise Error(f'unknown instruction {line}')


def read(path, root):
    """The lines of a source file and what it includes: (file, line number, text)."""
    text = re.sub(r'/\*.*?\*/', lambda m: '\n' * m[0].count('\n'), open(os.path.join(root, path)).read(), flags=re.S)
    for n, line in enumerate(text.split('\n'), 1):
        line = line.strip()
        if m := re.fullmatch(r'\.include "(.*)"', line):
            yield from read(m[1], root)
        elif line and not line.startswith('.global '):
            yield path, n, re.sub(r'\s+', ' ', line) if '"' not in line else line


def directive(at, line, labels):
    op, _, rest = line.partition(' ')
    if op in ('.ascii', '.asciz'):
        return rest.strip()[1:-1].encode('latin-1').decode('unicode_escape').encode('latin-1') + (b'\0' if op == '.asciz' else b'')
    if op == '.balign':
        return bytes(-at % int(rest, 0))
    if op == '.space':
        n, _, fill = rest.partition(',')
        return bytes([value(fill or '0', None)]) * value(n, None)
    size = {'.byte': 1, '.2byte': 2, '.4byte': 4}.get(op)
    if not size:
        raise Error(f'unknown directive {op}')
    top = 1 << 8 * size
    return b''.join((fits(value(x, labels), -top // 2, top, x) & (top - 1)).to_bytes(size, 'big') for x in rest.split(','))


def assemble(path, root, base=0, defines=()):
    """The program and its labels. defines: labels from elsewhere, name to value."""
    lines = list(read(path, root))
    labels, places, at = dict(defines), [], base
    for here in lines:
        file, n, line = here
        try:
            if line.endswith(':'):
                if line[:-1] in labels:
                    raise Error(f'{line[:-1]} is there twice')
                labels[line[:-1]] = at
            elif line.startswith('.set '):
                name, v = line[5:].split(',')
                labels[name.strip()] = value(v, labels)
            else:
                places.append((at, here))
                at += len(directive(at, line, None) if line[0] == '.' else instruction(at, line, None))
        except (Error, TypeError, KeyError, IndexError) as e:
            raise SystemExit(f'{file}:{n}: {e}  [{line}]')
    out = bytearray()
    for where, (file, n, line) in places:
        try:
            code = directive(where, line, labels) if line[0] == '.' else instruction(where, line, labels)
            if where != base + len(out):
                raise Error('the length changed between the passes')
            if line[0] != '.' and where & 1:
                raise Error('an instruction at an odd address')
            out += code
        except (Error, TypeError, KeyError, IndexError) as e:
            raise SystemExit(f'{file}:{n}: {e}  [{line}]')
    return bytes(out), labels
