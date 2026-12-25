"""The names of src/shared.s, the settings and results the programs share, for the code that isn't built with them."""
import functools
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


@functools.lru_cache(None)
def names():
    """Each name's address."""
    at = {}
    for name, base, value in re.findall(r'^\s*\.set (\w+), (?:(\w+) \+ )?(0x[0-9A-F]+)',
                                        open(os.path.join(ROOT, 'src', 'shared.s')).read(), re.M):
        at[name] = (at[base] if base else 0) + int(value, 16)
    return at


def named(text):
    """text with the names' addresses in their place."""
    return re.sub(r'\b(?:SHARED\w*|DISC_DIRECTORY)\b',
                  lambda m: f'0x{names()[m[0]]:08X}' if m[0] in names() else m[0], text)


def defines():
    """The names as C macros."""
    return ''.join(f'#define {n} 0x{a:08X}\n' for n, a in names().items())
