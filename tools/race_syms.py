"""Where things are in the race program, for the code outside it that names them.

The race program is built from src/race (tools/build_race.py), and its functions can
move. What the rest of the disc's code and tools know by the addresses below, where the
first build from source had them, is looked up by label in the .elf beside the build, and so are the race's variables, RACE_VAR_<label in src/race/ram.s>:
build/race/race.bin's, or make disc RACE=<race.bin>'s. Only its first
function never moves: the main program enters the race at 06028000.

usage: race_syms.py <files dir>
  Puts the race's addresses into the main program (DAYTONA/0) there.
"""
import functools
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RACE = os.environ.get('RACE') or os.path.join(ROOT, 'build', 'race', 'race.bin')
RACE_AT = 0x06028000
KERNEL_AT = 0x06005200
# address in the first build from source: (its name in src/, its label in src/race)
NAMES = {
    0x060285AC: ('RACE_DEMO_TICK_AT', '.L_pool_060285AC'),
    0x06029280: ('RACE_LOADED', 'race_start_loaded'),
    0x06029F20: ('RACE_COURSE_NEAR', '.L_pool_06029F20'),
    0x0602A100: ('RACE_COURSE_NEAR_SLAVE', '.L_pool_0602A100'),
    0x060294E8: ('RACE_ATTRACT_SONG_AT', 'race_start_attract_song'),
    0x06030B7C: ('RACE_SONG_START', 'play_course_song'),
    0x06031DFA: ('RACE_CCE_DEMO', 'cce_attract_tick'),
    0x06031EB4: ('RACE_TITLE_TICK', '.L_CAR_BLOCK_NUMBER_06031EB4'),
    0x06031ED8: ('RACE_TITLE_START_AT', '.L_unused_cce_title_start_06031ED8'),
    0x06031EF8: ('RACE_TITLE_STILL_AT', '.L_pool_06031EF8'),
    0x06031F04: ('RACE_TITLE_BLINK_AT', '.L_unused_cce_title_blink_06031F04'),
    0x060334FC: ('RACE_IS_DUSA', 'car_choice_is_dusa'),
    0x0603C8F8: ('RACE_ATTRACT_FADE', 'attract_attract_fade'),
    0x0603C970: ('RACE_DEMO_VBL', 'attract_demo_vbl'),
    0x0603C984: ('RACE_VBL_COUNT', '.L_pool_attract_vbl_count'),
    0x0603C988: ('RACE_VBL_SAVED', '.L_pool_attract_vbl_saved'),
    0x0603CB30: ('RACE_BGM_SONGS', 'bgm_tables_bgm_songs'),
    0x0603CD34: ('RACE_AI_HOLD', '.L_pool_attract_ai_hold'),
    0x06043C20: ('RACE_COURSE_LIST', '.L_pool_course_list_list_at'),
    0x06043CAC: ('RACE_COURSE_NEAR_LIST', '.L_pool_course_list_k_14000'),
    0x06045E06: ('RACE_POLYGON_TAIL', 'bucket_add'),
    0x06047B90: ('RACE_LIST_COPY', 'copy_commands_to_vram'),
    0x06047E0C: ('RACE_ATAN2', 'atan2'),
    0x0604ECFC: ('RACE_DEMOTTL_NAME', 'demottl_bin_name'),
    0x0604F028: ('RACE_PAD_CAMERA_KEYS', 'DAT_0604F028'),
    0x0604F050: ('RACE_WHEEL_CAMERA_KEYS', 'DAT_0604F050'),
    0x0604F078: ('RACE_PAD3D_CAMERA_KEYS', 'DAT_0604F078'),
    0x0604F870: ('RACE_DRIVE_KEYS', 'DAT_0604F870'),
}
# What patches/options and patches/probe change in the race program, by address in the first build
# from source: (its label in src/race, how far past it). tools/apply_patches.py goes by these.
PATCHED = {
    0x060320AA: ('ending_start', 0xE),
    0x06032EB6: ('results_screen_start', 0x78),
    0x06033434: ('.L_06033422', 0x12),
    0x06033660: ('check_all_courses_won', 0xA),
    0x06033678: ('check_all_courses_won', 0x22),
    0x06033682: ('check_all_courses_won', 0x2C),
    0x06044890: ('draw_map_cars', 0x48),
    0x0603CB7E: ('.L_wpool_bgm_tables_bgm_ending_ticks', 0xC),
}
# DAYTONA/0's words that hold one of them, by label in src/main: load_attract_half's
KERNEL_WORDS = {'attract_file_name_at': 0x0604ECFC, 'race_goes_on_at': 0x06029280}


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
    elf = os.path.splitext(RACE)[0] + '.elf'
    if not os.path.exists(elf):
        sys.exit(f'{elf} is missing: make race')
    return elf_labels(elf)


def kernel_words():
    """KERNEL_WORDS by where they are in DAYTONA/0."""
    import main_syms        # which imports this
    return {main_syms.at(label): address for label, address in KERNEL_WORDS.items()}


def at(address):
    """Where what the first build from source had at address is now."""
    if address == RACE_AT:
        return address
    return labels()[NAMES[address][1]]


def patched_at(address):
    """Where a patch that names address in the first build from source has to go now."""
    if address == RACE_AT:
        return address
    if address not in PATCHED:
        sys.exit(f'{address:08X} in the race program: tools/race_syms.py\'s PATCHED has no label for it')
    label, past = PATCHED[address]
    return labels()[label] + past


def var(label):
    """Where a variable of the race program is (src/race/ram.s)."""
    if label not in variables():
        sys.exit(f'src/race/ram.s has no variable {label}')
    return variables()[label]


@functools.lru_cache(None)
def variables():
    here = [(labels()[n], labels()[n + '_end']) for n in ('race_ram', 'race_far_ram', 'race_model_ram') if n in labels()]
    return {n: a for n, a in labels().items() if any(first <= a < end for first, end in here) and
            re.fullmatch(r'[A-Za-z_]\w*', n) and n not in ('race_ram', 'race_far_ram', 'race_model_ram')}


def variable_defines():
    """The race's variables as C macros, RACE_VAR_<label>."""
    return ''.join(f'#define RACE_VAR_{n} 0x{a:08X}\n' for n, a in sorted(variables().items()))


def defines():
    """The names and the variables as C macros, for src/attract.c and src/vdp1x.c."""
    return variable_defines() + ''.join(f'#define {name} 0x{at(a):08X}\n' for a, (name, _) in sorted(NAMES.items()))


def named(asm):
    """Assembly with each name replaced by its address."""
    asm = re.sub(r'\bRACE_VAR_(\w+)', lambda m: f'0x{var(m[1]):08X}', asm)
    for a, (name, _) in NAMES.items():
        asm = asm.replace(name, f'0x{at(a):08X}')
    assert 'RACE_' not in asm, 'a name tools/race_syms.py doesn\'t have'
    return asm


def main():
    out = sys.argv[1]
    path = os.path.join(out, 'DAYTONA', '0')
    kernel = bytearray(open(path, 'rb').read())
    for word, address in kernel_words().items():
        have, = struct.unpack_from('>I', kernel, word - KERNEL_AT)
        assert have == address, f'{word:08X} holds {have:08X}, not {address:08X}'
        struct.pack_into('>I', kernel, word - KERNEL_AT, at(address))
    open(path, 'wb').write(kernel)
    moved = sum(at(a) != a for a in NAMES)
    print(f'race program: {RACE}, {moved} of the {len(NAMES)} addresses named outside it have moved')


if __name__ == '__main__':
    main()
