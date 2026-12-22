"""Where things are in the race program, for the code outside it that names them.

Normally RACE.BIN is CCE's file with patches/*.patch applied, and everything in it
stays where it was: the addresses below. With RACE=<race.bin> (make disc RACE=, the
build of saturn-daytona-cce-re's src/race, whose functions can move), each address
comes from the labels of the .elf beside that file instead. 06028000-0602980F never
moves: the main program enters the race there.

usage: race_syms.py <files dir>
  With RACE set: puts that race program into <files dir> in place of the patched
  one, and its addresses into the main program (DAYTONA/0).
"""
import functools
import os
import struct
import sys

RACE_AT, PINNED_END = 0x06028000, 0x06029810
KERNEL_AT = 0x06005200
# address in the patched RACE.BIN: (its name in src/, its label in saturn-daytona-cce-re)
NAMES = {
    0x06030B7C: ('RACE_SONG_START', 'FUN_06030B7C'),
    0x06031DFA: ('RACE_CCE_DEMO', 'FUN_06031DFA'),
    0x06031EB4: ('RACE_TITLE_TICK', '.L_wpool_06031EB4'),
    0x06031ED8: ('RACE_TITLE_START_AT', '.L_pool_06031ED8'),
    0x06031EF8: ('RACE_TITLE_STILL_AT', '.L_pool_06031EF8'),
    0x06031F04: ('RACE_TITLE_BLINK_AT', '.L_pool_06031F04'),
    0x060334FC: ('RACE_IS_DUSA', 'car_choice_is_dusa'),
    0x0603C8F8: ('RACE_ATTRACT_FADE', 'attract_attract_fade'),
    0x0603C970: ('RACE_DEMO_VBL', 'attract_demo_vbl'),
    0x0603C984: ('RACE_VBL_COUNT', '.L_pool_attract_vbl_count'),
    0x0603C988: ('RACE_VBL_SAVED', '.L_pool_attract_vbl_saved'),
    0x0603CB30: ('RACE_BGM_SONGS', 'bgm_tables_bgm_songs'),
    0x0603CD34: ('RACE_AI_HOLD', '.L_pool_attract_ai_hold'),
    0x06043C20: ('RACE_COURSE_LIST', '.L_pool_course_list_list_at'),
    0x06045E06: ('RACE_POLYGON_TAIL', 'FUN_06045E06'),
    0x06047B90: ('RACE_LIST_COPY', 'FUN_06047B90'),
    0x06047E0C: ('RACE_ATAN2', 'FUN_06047E0C'),
    0x0604ECFC: ('RACE_DEMOTTL_NAME', 'DAT_0604ECFC'),
    0x0604F028: ('RACE_PAD_CAMERA_KEYS', 'DAT_0604F028'),
    0x0604F050: ('RACE_WHEEL_CAMERA_KEYS', 'DAT_0604F050'),
    0x0604F078: ('RACE_PAD3D_CAMERA_KEYS', 'DAT_0604F078'),
    0x0604F870: ('RACE_DRIVE_KEYS', 'DAT_0604F870'),
}
# DAYTONA/0's words that hold one of them: patches/attract_load.s's name_at
KERNEL_WORDS = {0x0600A934: 0x0604ECFC}


def elf_labels(path):
    """An ELF32 big-endian file's labels, by name."""
    d = open(path, 'rb').read()
    assert d[:6] == b'\x7fELF\x01\x02', path
    off, = struct.unpack_from('>I', d, 32)
    size, count = struct.unpack_from('>HH', d, 46)
    sections = [struct.unpack_from('>10I', d, off + i * size) for i in range(count)]
    out = {}
    for s in sections:
        if s[1] == 2:       # SHT_SYMTAB; its names are in section s[6]
            names = sections[s[6]][4]
            for at in range(s[4], s[4] + s[5], 16):
                name, value = struct.unpack_from('>II', d, at)
                end = d.index(b'\0', names + name)
                out[d[names + name:end].decode()] = value
    return out


@functools.lru_cache(None)
def labels():
    race = os.environ.get('RACE')
    return elf_labels(os.path.splitext(race)[0] + '.elf') if race else None


def at(address):
    """Where what the patched RACE.BIN has at address is in the race program being built."""
    if RACE_AT <= address < PINNED_END:
        return address
    _, label = NAMES[address]
    return labels()[label] if labels() else address


def defines():
    """The names as C macros, for src/attract.c and src/vdp1x.c."""
    return ''.join(f'#define {name} 0x{at(a):08X}\n' for a, (name, _) in sorted(NAMES.items()))


def named(asm):
    """Assembly with each name replaced by its address."""
    for a, (name, _) in NAMES.items():
        asm = asm.replace(name, f'0x{at(a):08X}')
    assert 'RACE_' not in asm, 'a name tools/race_syms.py doesn\'t have'
    return asm


def main():
    out, race = sys.argv[1], os.environ['RACE']
    data = open(race, 'rb').read()
    path = os.path.join(out, 'DAYTONA', 'RACE.BIN')
    patched = open(path, 'rb').read()
    assert len(data) == len(patched), f'{race} is {len(data)} bytes, RACE.BIN {len(patched)}'
    open(path, 'wb').write(data)
    path = os.path.join(out, 'DAYTONA', '0')
    kernel = bytearray(open(path, 'rb').read())
    for word, address in KERNEL_WORDS.items():
        have, = struct.unpack_from('>I', kernel, word - KERNEL_AT)
        assert have == address, f'{word:08X} holds {have:08X}, not {address:08X}'
        struct.pack_into('>I', kernel, word - KERNEL_AT, at(address))
    open(path, 'wb').write(kernel)
    moved = sum(at(a) != a for a in NAMES)
    print(f'race program: {race}, {"the patched one byte for byte" if data == patched else "not the patched one"}; '
          f'{moved} of the {len(NAMES)} addresses named outside it have moved')


if __name__ == '__main__':
    main()
