"""Where things are in the menu, for the code and tools outside src/menu that name them.

The menu is built from src/menu (tools/build_prog.py), and what is in it can move. Those
outside know it by the addresses CCE's file has; here each is looked up by its label
in the .elf beside the build, build/menu/menu.bin's or MENU=<menu.bin>'s.
"""
import functools
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import race_syms  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MENU = os.environ.get('MENU') or os.path.join(ROOT, 'build', 'menu', 'menu.bin')
MENU_AT = 0x06028000
NAMES = {       # CCE's address: its label in src/menu. Data without a name has CCE's address in its label.
    0x06028B80: 'clear_box',
    0x0602991C: 'draw_picture',
    0x0602A800: 'draw_modes',
    0x0602EE38: 'car_list_1p_up',
    0x0602EEB8: 'car_list_1p_not_up',
    0x0602F198: 'car_list_1p_done',
    0x0602F1DE: 'car_list_2p_up',
    0x0602F210: 'car_list_2p_not_up',
    0x0602F508: 'car_list_2p_done',
    0x0602F83E: 'draw_car_picture',
    0x0602F916: 'car_picture_7',
    0x0602F934: 'car_picture_1',
    0x0602F952: 'car_picture_0',
    0x0602F970: 'car_picture_6',
    0x0602F98E: 'car_picture_5',
    0x0602F9AC: 'car_picture_2',
    0x0602F9CA: 'car_picture_4',
    0x0602F9E8: 'car_picture_3',
    0x0602FA06: 'car_picture_all',
    0x0602FA90: 'car_picture_9',
    0x0602FAAE: 'car_picture_10',
    0x0602FACA: 'car_picture_put',
    0x0602FAF0: 'draw_gearboxes_rest',
    0x060312DC: 'sound_rows_rest',
    0x06031846: 'sound_page_moved',
    0x060318E4: 'sound_page_redraw',
    0x060318F8: 'sound_page_buttons',
    0x060319D2: 'sound_page_stored',
    0x060325D4: 'draw_button_words',
    0x06032F74: 'pad_layout_group',
    0x06034CC2: 'start_mode_fade_out',
    0x06041880: 'save_names',
    0x060418A2: 'title_state',
    0x06042369: 'menu_state',
    0x0604236A: 'select_state',
    0x06042554: 'options_page_step',
    0x06052CA4: 'mode_cursor',
    0x06053954: 'sound_cursor',
    0x060539A4: 'sound_option_values',
    0x0605397C: 'fade_state',
    0x0605397E: 'fade_level',
}


@functools.lru_cache(None)
def labels():
    elf = os.path.splitext(MENU)[0] + '.elf'
    if not os.path.exists(elf):
        sys.exit(f'{elf} is missing: make menu')
    return race_syms.elf_labels(elf)


def at(address):
    """Where what CCE's menu has at address is now."""
    name = NAMES.get(address, f'DAT_{address:08X}')
    if name not in labels():
        sys.exit(f'{address:08X} in the menu: src/menu has no label {name} (tools/menu_syms.py)')
    return labels()[name]


def named(asm):
    """Assembly with each MENU_<CCE's address> replaced by where that is now."""
    return re.sub(r'\bMENU_([0-9A-F]{8})\b', lambda m: f'0x{at(int(m[1], 16)):08X}', asm)


def defines():
    """The names as C macros, MENU_<name>, for src/menu_title.c, src/autotest.c and src/bot."""
    return ''.join(f'#define MENU_{name} 0x{at(a):08X}\n' for a, name in sorted(NAMES.items()))
