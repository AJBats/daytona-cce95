/* load_saves: CCE's 0602E462-0602E67F
 * The same code as the backup program's load_saves.
 * Nothing in the program leads here. */
    .global load_saves
load_saves:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_find_save_devices_0602E630, r3
    jsr @r3
    nop
    mov.l .L_DAT_0603F8C4_0602E634, r0
    mov #0x0, r4
    mov.w @r0, r0
    mov r4, r13
    extu.w r0, r0
    cmp/eq #0x2, r0
    bf/s .L_0602E48C
    mov r4, r8
    bra .L_0602E48E
    mov #0x1, r11
.L_0602E48C:
    mov r4, r11
.L_0602E48E:
    extu.b r11, r0
    mov.l .L_pool_0602E638, r14
    tst r0, r0
    mov.l .L_pack_save_0602E63C, r10
    mov.l .L_set_defaults_0602E640, r12
    bf/s .L_0602E4A0
    mov.b r4, @r14
    bra .L_0602E5CE
    nop
.L_0602E4A0:
    mov.l .L_write_cartridge_save_0602E644, r9
    mov #0x0, r5
    bsr has_save_file
    mov #0x1, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E546
    mov.b @r14, r0
    or #0x1, r0
    bsr load_cartridge_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_0602E502
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E4F2
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_0602E4E4
    jsr @r12
    mov #0x11, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_0602E648, r3
    jsr @r3
    nop
    bra .L_0602E4FA
    nop
.L_0602E4E4:
    mov.l .L_unpack_save_0602E64C, r3
    jsr @r3
    nop
    jsr @r9
    nop
    bra .L_0602E508
    mov #0x12, r13
.L_0602E4F2:
    jsr @r12
    mov #0x10, r13
    jsr @r10
    nop
.L_0602E4FA:
    jsr @r9
    nop
    bra .L_0602E508
    nop
.L_0602E502:
    mov.l .L_unpack_save_0602E64C, r2
    jsr @r2
    nop
.L_0602E508:
    exts.w r13, r3
    tst r3, r3
    bf .L_0602E5D0
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E530
    mov.b @r14, r0
    or #0x2, r0
    bsr load_ghosts
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_0602E5D0
    bsr write_empty_ghosts
    nop
    bra .L_0602E5D0
    nop
.L_0602E530:
    mov.l .L_save_cartridge_0602E650, r2
    mov.l .L_pool_0602E654, r3
    mov.l @(16, r2), r1
    cmp/hs r3, r1
    bf .L_0602E5BA
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_0602E5D0
    nop
.L_0602E546:
    mov #0x1C, r0
    mov.l .L_save_cartridge_0602E650, r2
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_0602E5CA
    mov.b @r14, r0
    mov #0x0, r5
    or #0x1, r0
    mov.b r0, @r14
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E58C
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_0602E57E
    jsr @r12
    mov #0x8, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_0602E648, r3
    jsr @r3
    nop
    bra .L_0602E584
    nop
.L_0602E57E:
    mov.l .L_unpack_save_0602E64C, r3
    jsr @r3
    nop
.L_0602E584:
    jsr @r9
    nop
    bra .L_0602E598
    nop
.L_0602E58C:
    jsr @r12
    nop
    jsr @r10
    nop
    jsr @r9
    nop
.L_0602E598:
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E5B0
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_0602E5D0
    nop
.L_0602E5B0:
    mov.l .L_save_cartridge_0602E650, r3
    mov.l .L_pool_0602E654, r2
    mov.l @(16, r3), r1
    cmp/hs r2, r1
    bt .L_0602E5BE
.L_0602E5BA:
    bra .L_0602E5D0
    mov #0xE, r13
.L_0602E5BE:
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_0602E5D0
    nop
.L_0602E5CA:
    bra .L_0602E5D0
    mov #0x1, r8
.L_0602E5CE:
    mov #0x1, r8
.L_0602E5D0:
    extu.b r8, r8
    tst r8, r8
    bt .L_0602E66C
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602E604
    mov.b @r14, r0
    or #0x4, r0
    bsr load_system_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_0602E5F4
    bra .L_0602E61C
    mov #0x8, r13
.L_0602E5F4:
    mov.l .L_unpack_save_0602E64C, r3
    jsr @r3
    nop
    extu.b r11, r11
    tst r11, r11
    bt .L_0602E66C
    bra .L_0602E66C
    mov #0xB, r13
.L_0602E604:
    mov.l .L_save_devices_0602E658, r2
    mov #0x1C, r0
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_0602E65C
    extu.b r11, r11
    mov.b @r14, r0
    tst r11, r11
    or #0x4, r0
    bt/s .L_0602E61C
    mov.b r0, @r14
    mov #0xB, r13
.L_0602E61C:
    jsr @r12
    nop
    jsr @r10
    nop
    mov.l .L_write_system_save_0602E648, r3
    jsr @r3
    nop
    bra .L_0602E66C
    nop
    .2byte 0xFFFF
    .balign 4
.L_find_save_devices_0602E630:
    .4byte find_save_devices
.L_DAT_0603F8C4_0602E634:
    .4byte DAT_0603F8C4
.L_pool_0602E638:
    .4byte SHARED_SAVE_FLAGS
.L_pack_save_0602E63C:
    .4byte pack_save
.L_set_defaults_0602E640:
    .4byte set_defaults
.L_write_cartridge_save_0602E644:
    .4byte write_cartridge_save
.L_write_system_save_0602E648:
    .4byte write_system_save
.L_unpack_save_0602E64C:
    .4byte unpack_save
.L_save_cartridge_0602E650:
    .4byte save_cartridge
.L_pool_0602E654:
    .4byte 0x0000F111
.L_save_devices_0602E658:
    .4byte save_devices
.L_0602E65C:
    extu.b r11, r11
    tst r11, r11
    bt .L_0602E666
    bra .L_0602E668
    mov #0xC, r13
.L_0602E666:
    mov #0x9, r13
.L_0602E668:
    jsr @r12
    nop
.L_0602E66C:
    lds.l @r15+, pr
    mov r13, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
