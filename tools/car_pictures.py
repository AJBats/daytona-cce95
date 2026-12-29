"""Car select's pictures of the cars on DUSA's body, rendered from its
model in both liveries: the Gallop for the Hornet (car 1) and the secret
car 9, and each '95 car's own (tools/team_liveries.py); and the choice of DUSA's
body or CCE's car (docs/car_select.md, docs/liveries.md).

usage: car_pictures.py <art dir> <cce extracted dir> <out dir>
  The art dir has the pictures, as tools/car_art.py drew them.
  Writes the car-select screens' files (ARC, TA, TWO_P, LINK and
  XBANDISE.DAT) and the '95 pictures (PICS95.BIN) under <out dir>/DAYTONA
  and lists them in PATCHED.txt.

Car select draws a car's picture on VDP2 NBG3: 13 x 27 cells of 8 x 8
256-colour chars, one 256-colour palette shared by all eleven pictures
(the screen file's +0x71BEA). The screen file is loaded at 0x250000 and
holds each picture as its chars, then a header (the chars' size) and the
13 x 27 map (char number x 2). Every car-select screen file has them at the
same place.

A car on DUSA's body is drawn top-down, nose up, as long and where CCE's
pictures have their cars, so its halo fades out inside the picture: its
model (POLYGON.BIN model 0) with its textures and the 16-colour tables of
each gearbox, shaded smooth as CCE's pictures are (render), in CCE's dark
halo (a palette ramp each screen sets from its own background to black).

CCE's palette was made for CCE's eight cars, and ours, put in its colours,
came out dithered. So each of our pictures has colours of its own (OWN,
entries 15-255 of the pictures' palette, CRAM 0x600): one index picture,
an automatic and a manual colour for each entry. With one player only one
picture shows, and the code puts its colours in the palette, and CCE's
back for CCE's own pictures. With two, both pictures share the palette,
so ours keep CCE's colours: their chars go through a remap to the nearest.
The palette can't grow instead: car select fills all 1024 colours of
colour RAM mode 0, and in mode 1 (2048) a screen in high resolution, as
car select is, can't blend palette colours (ST-058, table 12.1), which its
screens do.

The Gallop's picture in CCE's colours, the manual one through a remap,
takes the place of the secret car's picture (Sega's drawing of DUSA's #41),
with the code that copies the pictures after its chars: the fallback for
when PICS95.BIN isn't there. The pictures in colours of their own (the
Gallop's and the '95 cars') don't fit in the screen files, so they go in
PICS95.BIN, which src/menu (car_pictures) loads after each car-select
screen into work RAM free in the menus (PICS_AT).

src/menu (car_pictures) points car select's picture switch at the code
for cars 1-9, calls it again whenever a player's gearbox cursor moves, and
gives it left and right on the car list. The code draws a car on DUSA's
body from its record (in PICS95.BIN when its tags show it all loaded, else
the Gallop's in the screen file) and sends any other car to its own case, as CCE
had it; left and right flip the Hornet and the '95 cars between DUSA's body
and CCE's car (patches/car_choice.s loads the car).
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(__file__))
import main_syms  # noqa: E402
import menu_syms  # noqa: E402
import sh2asm  # noqa: E402
from car_art import (CHARS_AT, CODE_AT, LOADED_AT, MAP_AT, MAX_CHARS, OWN, PALETTE, PICS_AT, PICS_TAG,  # noqa: E402
                     SLOT_END)
from team_liveries import CARS as NINETY_FIVE  # noqa: E402

SCREENS = ('ARC.DAT', 'TA.DAT', 'TWO_P.DAT', 'LINK.DAT', 'XBANDISE.DAT')
SWITCH, SWITCH_BASE = 0x0602F900, 0x0602F8E8    # the picture switch's words (braf base), as CCE had them

CODE = '''
.org {code_at:#x}
    bra    picture
    nop
    bra    gear
    nop
    bra    input_1p
    nop
    bra    input_2p
    nop

; SLCT 0602FA06, car select's picture case for cars 1-11, jumps here
; (player at @(8,r15)). A car on DUSA's body: the chars for the player's
; gearbox, then the map as the other cases draw it (0602FACA, the rest of
; the picture routine). Any other: the car's own case, as CCE had it.
picture:
    mov.b  @(8,r15),r0
    bsr    source
    mov    r0,r4
    tst    r0,r0
    bf     dusa_picture
    bsr    cce_colours_1p
    nop
    mov.l  cars,r1
    add    r4,r1
    mov.b  @r1,r0
    shll2  r0
    mov    r0,r2
    mova   cases,r0
    mov.l  @(r0,r2),r0
    jmp    @r0
    nop
dusa_picture:
    mov.l  r0,@-r15
    bsr    copy_chars
    mov    r0,r3
    mov.l  @r15+,r3
    mov.l  r12,@-r15
    mov.l  r14,@-r15
    mov.l  r9,@-r15
    mov    #13,r2
    mov.l  r2,@-r15
    mov.l  @(4,r3),r4       ; the record's map
    mov    r11,r5
    mov    r13,r6
    mov    r10,r7
    mov.l  map_draw,r0
    jmp    @r0
    nop

; SLCT 0602FAE6, the gearbox cursor's draw (r4 the player), jumps here
; after each move: its first steps, the chars again, then back to it.
gear:
    mov.l  r14,@-r15
    mov.l  r13,@-r15
    mov.l  r12,@-r15
    mov.l  r11,@-r15
    exts.b r4,r12
    sts.l  pr,@-r15
    bsr    chars_for
    nop
    lds.l  @r15+,pr
    mov    r12,r4
    mov.l  gear_back,r0
    jmp    @r0
    nop

; SLCT 0602EE2C and 0602F1D2, each player's car list input (r13 the sound
; call), jump here: left or right on the Hornet flips that player's choice
; of car, else up and down go on as before.
input_1p:
    mov.l  @(4,r15),r2
    mov.w  @r2,r5
    extu.w r5,r5
    bsr    flip
    mov    #0,r4
    bt     flipped_1p
    mov.w  k_up,r2
    tst    r2,r5
    bt     not_up_1p
    mov.l  up_1p,r0
    jmp    @r0
    nop
not_up_1p:
    mov.l  down_1p,r0
    jmp    @r0
    nop
flipped_1p:
    mov.l  done_1p,r0
    jmp    @r0
    nop
input_2p:
    mov.l  @r15,r2
    mov.w  @r2,r5
    extu.w r5,r5
    bsr    flip
    mov    #1,r4
    bt     flipped_2p
    mov.l  pad_2p,r4        ; as the handler had it
    mov.w  k_up,r2
    tst    r2,r5
    bt     not_up_2p
    mov.l  up_2p,r0
    jmp    @r0
    nop
not_up_2p:
    mov.l  down_2p,r0
    jmp    @r0
    nop
flipped_2p:
    mov.l  done_2p,r0
    jmp    @r0
    nop

; T = left or right (r5 the buttons pressed) on player r4's car with a
; choice of body (the Hornet, the '95 liveries): its choice flipped, the
; cursor's sound, and its picture drawn again.
flip:
    mov.w  k_sides,r0
    tst    r0,r5
    bt     no_flip
    mov.l  cars,r1
    add    r4,r1
    mov.b  @r1,r0
    tst    r0,r0
    bt     can_flip
{flip_cars}    bra    no_flip
    nop
can_flip:
    sts.l  pr,@-r15
    mov.l  r4,@-r15
    mov.l  choices,r1
    add    r4,r1
    mov.b  @r1,r0
    xor    #1,r0
    mov.b  r0,@r1
    mov    #1,r6
    mov    #1,r5
    jsr    @r13
    mov    #0,r4
    mov.l  @r15,r4
    mov    #27,r6
    mov    #73,r5           ; player 2's column
    tst    r4,r4
    bf     redraw
    mov    #46,r5           ; one player's
    mov.l  mode,r0
    mov.b  @r0,r0
    cmp/eq #12,r0
    bt     two_players
    cmp/eq #13,r0
    bf     redraw
two_players:
    mov    #43,r5           ; player 1's in two-player
redraw:
    mov.l  picture_draw,r0
    jsr    @r0
    nop
    mov.l  @r15+,r4
    lds.l  @r15+,pr
    rts
    sett
no_flip:
    rts
    clrt

; Player r4's picture on DUSA's body: r0 = its record (below), or 0 for
; CCE's own picture. The secret car, and with DUSA's body chosen the
; Hornet, have the Gallop's: the pictures file's record 8, or failing that
; the one in this file; a '95 car has its own in the pictures file
; (PICS95.BIN, at {pics_at:#x} since the screen's load, patches/
; car_pictures.s). Uses r0-r3.
source:
    sts.l  pr,@-r15
    mov.l  cars,r1
    add    r4,r1
    mov.b  @r1,r0
    cmp/eq #8,r0
    bt     gallop
    mov    r0,r2
    mov.l  choices,r1
    add    r4,r1
    mov.b  @r1,r0
    tst    r0,r0
    bf     no_source
    tst    r2,r2
    bt     gallop
    bsr    lookup
    nop
    bra    source_done
    nop
gallop:
    bsr    lookup
    mov    #8,r2
    tst    r0,r0
    bf     source_done
    mova   gallop_record,r0
    bra    source_done
    nop
no_source:
    mov    #0,r0
source_done:
    lds.l  @r15+,pr
    rts
    nop

; Record r2 of the pictures file -> r0, or 0 when it has none or isn't all
; loaded: its tag at both ends. Uses r0-r3.
lookup:
    mov.l  pics,r1
    mov.l  @r1,r0
    mov.l  tag,r3
    cmp/eq r3,r0
    bf     lookup_none
    shll2  r2
    add    r1,r2
    mov.l  @(4,r2),r0
    tst    r0,r0
    bt     lookup_done
    mov.l  @(48,r1),r2      ; the end tag's address
    mov.l  @r2,r2
    cmp/eq r3,r2
    bt     lookup_done
lookup_none:
    mov    #0,r0
lookup_done:
    rts
    nop

; Player r4's picture chars into its VRAM when its car is on DUSA's body.
chars_for:
    sts.l  pr,@-r15
    bsr    source
    nop
    tst    r0,r0
    bt     chars_none
    bsr    copy_chars
    mov    r0,r3
chars_none:
    lds.l  @r15+,pr
    rts
    nop

; A record: the chars' size in words, the map, the chars; for each gearbox
; (automatic, manual) its own colours (entries 15-255 of the pictures'
; palette, CRAM 0x600) or 0, and its chars' remap to CCE's colours or 0.
; Record r3's chars into player r4's VRAM for the player's gearbox. With one
; player, the picture's own colours go in the palette (CCE's when it has
; none); with two, both pictures share CCE's colours, so its chars go
; through the remap. Uses r0-r7.
copy_chars:
    mov.l  gears,r1
    add    r4,r1
    mov.b  @r1,r7
    shll2  r7
    mov    r3,r0
    add    r7,r0
    mov.l  @(12,r0),r6      ; the gearbox's own colours
    mov.l  @(20,r0),r7      ; its remap
    mov.l  mode,r0
    mov.b  @r0,r0
    cmp/eq #12,r0
    bt     to_vram
    cmp/eq #13,r0
    bt     to_vram
    tst    r6,r6
    bf     own_colours
    mov.l  cce_colours,r6
    bra    set_colours
    nop
own_colours:
    mov    #0,r7
set_colours:
    mov.l  colours_at,r5
    mov    #-15,r1
    extu.b r1,r1            ; 241 entries
colour:
    mov.w  @r6+,r2
    mov.w  r2,@r5
    dt     r1
    bf/s   colour
    add    #2,r5
to_vram:
    mov.l  vram_1p,r5
    tst    r4,r4
    bt     have_vram
    mov.l  vram_2p,r5
have_vram:
    mov.l  @(8,r3),r6       ; chars
    mov    r7,r0            ; remap
    mov.l  @r3,r3           ; words
    tst    r0,r0
    bt     straight
remapped:
    mov.w  @r6+,r1
    extu.b r1,r2
    shlr8  r1
    extu.b r1,r1
    mov.b  @(r0,r1),r1
    mov.b  @(r0,r2),r2
    shll8  r1
    extu.b r2,r2
    or     r2,r1
    mov.w  r1,@r5
    dt     r3
    bf/s   remapped
    add    #2,r5
    rts
    nop
straight:
    mov.w  @r6+,r1
    mov.w  r1,@r5
    dt     r3
    bf/s   straight
    add    #2,r5
    rts
    nop

; With one player, CCE's colours back in the pictures' palette, for CCE's
; own picture. Uses r0-r3.
cce_colours_1p:
    mov.l  mode,r0
    mov.b  @r0,r0
    cmp/eq #12,r0
    bt     cce_done
    cmp/eq #13,r0
    bt     cce_done
    mov.l  cce_colours,r1
    mov.l  colours_at,r2
    mov    #-15,r3
    extu.b r3,r3
cce_colour:
    mov.w  @r1+,r0
    mov.w  r0,@r2
    dt     r3
    bf/s   cce_colour
    add    #2,r2
cce_done:
    rts
    nop
k_up:
    .word  0x1000
k_sides:
    .word  0xC000
.align 4
map_draw:
    .long  MENU_0602FACA
gear_back:
    .long  MENU_0602FAF0
up_1p:
    .long  MENU_0602EE38
down_1p:
    .long  MENU_0602EEB8
done_1p:
    .long  MENU_0602F198
up_2p:
    .long  MENU_0602F1DE
down_2p:
    .long  MENU_0602F210
done_2p:
    .long  MENU_0602F508
pad_2p:
    .long  MAIN_pad_2       ; player 2's pad
picture_draw:
    .long  MENU_0602F83E
mode:
    .long  MENU_06042369       ; 12 or 13 in two-player modes
cars:
    .long  0x002FC230
gears:
    .long  0x002FC3A7
choices:
    .long  0x002FC3A9       ; 0 DUSA's body, 1 CCE's car (patches/car_choice.s)
vram_1p:
    .long  0x25E10000
vram_2p:
    .long  0x25E18000
colours_at:
    .long  0x25F0061E       ; the pictures' palette (CRAM 0x600), entry 15
cce_colours:
    .long  {cce_colours:#x}       ; CCE's, in the screen file, entry 15
pics:
    .long  {pics_at:#x}
tag:
    .long  {tag:#x}
; each car's own case, as CCE had it, for CCE's picture
cases:
{cases}
gallop_record:
    .long  {n_words}
    .long  {map_at:#x}
    .long  {chars_at:#x}
    .long  0
    .long  0
    .long  0
    .long  remap
remap:
'''


def build(art, cce):
    """The car-select screen files with the Gallop's picture and the code,
    and the '95 cars' pictures file. -> ({file: data}, the Gallop's chars)"""
    pics95, chars, cells, remap = (open(os.path.join(art, n), 'rb').read()
                                  for n in ('PICS95.BIN', 'gallop.chars', 'gallop.map', 'gallop.remap'))
    slct = open(os.path.join(cce, 'DAYTONA', 'SLCT.BIN'), 'rb').read()
    screens = {s: open(os.path.join(cce, 'DAYTONA', s), 'rb').read() for s in SCREENS}
    arc = screens['ARC.DAT']
    flip_cars = ''.join(f'    cmp/eq #{n - 1},r0\n    bt     can_flip\n' for n in NINETY_FIVE)
    words = struct.unpack_from('>11H', slct, SWITCH - 0x06028000)
    cases = ''.join(f'    .long  {menu_syms.at(SWITCH_BASE + w):#x}\n' for w in words)
    (org, code), = sh2asm.assemble(main_syms.named(menu_syms.named(CODE)).format(code_at=CODE_AT, n_words=len(chars) // 2, flip_cars=flip_cars,
                                               map_at=MAP_AT, chars_at=CHARS_AT, cases=cases,
                                               pics_at=PICS_AT, tag=PICS_TAG,
                                               cce_colours=LOADED_AT + PALETTE + 2 * OWN[0]).splitlines())
    code += remap
    assert CODE_AT + len(code) <= MAP_AT, f'code and remap run to 0x{CODE_AT + len(code):X}'
    slot = bytearray(SLOT_END - CHARS_AT)
    slot[:len(chars)] = chars
    slot[CODE_AT - CHARS_AT:CODE_AT - CHARS_AT + len(code)] = code
    slot[MAP_AT - CHARS_AT:] = cells
    out = {}
    for name, data in screens.items():
        assert data[CHARS_AT - LOADED_AT:SLOT_END - LOADED_AT] == arc[CHARS_AT - LOADED_AT:SLOT_END - LOADED_AT]
        out[name] = data[:CHARS_AT - LOADED_AT] + bytes(slot) + data[SLOT_END - LOADED_AT:]
    out['PICS95.BIN'] = pics95
    return out, len(chars) // 64


def main():
    art, cce, dst = sys.argv[1], sys.argv[2], sys.argv[3]
    out, n_chars = build(art, cce)
    os.makedirs(os.path.join(dst, 'DAYTONA'), exist_ok=True)
    for name, data in out.items():
        open(os.path.join(dst, 'DAYTONA', name), 'wb').write(data)
    listing = os.path.join(dst, 'PATCHED.txt')
    have = open(listing).read().split() if os.path.exists(listing) else []
    have += [f'DAYTONA/{n}' for n in out if f'DAYTONA/{n}' not in have]
    open(listing, 'w').write(''.join(n + '\n' for n in sorted(have)))
    print(f'car pictures: DUSA\'s car in both liveries, {n_chars} chars (room for {MAX_CHARS}); '
          f'PICS95.BIN {len(out["PICS95.BIN"])} bytes for cars {sorted(NINETY_FIVE)}')


if __name__ == '__main__':
    main()
