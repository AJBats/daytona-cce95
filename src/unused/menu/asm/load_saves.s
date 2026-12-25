/* load_saves: CCE's 06037672-0603788F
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
    mov.l .L_find_save_devices_06037840, r3
    jsr @r3
    nop
    mov.l .L_save_cartridge_parts_06037844, r0
    mov #0x0, r4
    mov.w @r0, r0
    mov r4, r13
    extu.w r0, r0
    cmp/eq #0x2, r0
    bf/s .L_0603769C
    mov r4, r8
    bra .L_0603769E
    mov #0x1, r11
.L_0603769C:
    mov r4, r11
.L_0603769E:
    extu.b r11, r0
    mov.l .L_pool_06037848, r14
    tst r0, r0
    mov.l .L_pack_save_0603784C, r10
    mov.l .L_set_defaults_06037850, r12
    bf/s .L_060376B0
    mov.b r4, @r14
    bra .L_060377DE
    nop
.L_060376B0:
    mov.l .L_write_cartridge_save_06037854, r9
    mov #0x0, r5
    bsr has_save_file
    mov #0x1, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06037756
    mov.b @r14, r0
    or #0x1, r0
    bsr load_cartridge_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_06037712
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06037702
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_060376F4
    jsr @r12
    mov #0x11, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_06037858, r3
    jsr @r3
    nop
    bra .L_0603770A
    nop
.L_060376F4:
    mov.l .L_unpack_save_0603785C, r3
    jsr @r3
    nop
    jsr @r9
    nop
    bra .L_06037718
    mov #0x12, r13
.L_06037702:
    jsr @r12
    mov #0x10, r13
    jsr @r10
    nop
.L_0603770A:
    jsr @r9
    nop
    bra .L_06037718
    nop
.L_06037712:
    mov.l .L_unpack_save_0603785C, r2
    jsr @r2
    nop
.L_06037718:
    exts.w r13, r3
    tst r3, r3
    bf .L_060377E0
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06037740
    mov.b @r14, r0
    or #0x2, r0
    bsr load_ghosts
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_060377E0
    bsr write_empty_ghosts
    nop
    bra .L_060377E0
    nop
.L_06037740:
    mov.l .L_save_cartridge_06037860, r2
    mov.l .L_pool_06037864, r3
    mov.l @(16, r2), r1
    cmp/hs r3, r1
    bf .L_060377CA
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_060377E0
    nop
.L_06037756:
    mov #0x1C, r0
    mov.l .L_save_cartridge_06037860, r2
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_060377DA
    mov.b @r14, r0
    mov #0x0, r5
    or #0x1, r0
    mov.b r0, @r14
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0603779C
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_0603778E
    jsr @r12
    mov #0x8, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_06037858, r3
    jsr @r3
    nop
    bra .L_06037794
    nop
.L_0603778E:
    mov.l .L_unpack_save_0603785C, r3
    jsr @r3
    nop
.L_06037794:
    jsr @r9
    nop
    bra .L_060377A8
    nop
.L_0603779C:
    jsr @r12
    nop
    jsr @r10
    nop
    jsr @r9
    nop
.L_060377A8:
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_060377C0
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_060377E0
    nop
.L_060377C0:
    mov.l .L_save_cartridge_06037860, r3
    mov.l .L_pool_06037864, r2
    mov.l @(16, r3), r1
    cmp/hs r2, r1
    bt .L_060377CE
.L_060377CA:
    bra .L_060377E0
    mov #0xE, r13
.L_060377CE:
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_060377E0
    nop
.L_060377DA:
    bra .L_060377E0
    mov #0x1, r8
.L_060377DE:
    mov #0x1, r8
.L_060377E0:
    extu.b r8, r8
    tst r8, r8
    bt .L_0603787C
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06037814
    mov.b @r14, r0
    or #0x4, r0
    bsr load_system_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_06037804
    bra .L_0603782C
    mov #0x8, r13
.L_06037804:
    mov.l .L_unpack_save_0603785C, r3
    jsr @r3
    nop
    extu.b r11, r11
    tst r11, r11
    bt .L_0603787C
    bra .L_0603787C
    mov #0xB, r13
.L_06037814:
    mov.l .L_save_devices_06037868, r2
    mov #0x1C, r0
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_0603786C
    extu.b r11, r11
    mov.b @r14, r0
    tst r11, r11
    or #0x4, r0
    bt/s .L_0603782C
    mov.b r0, @r14
    mov #0xB, r13
.L_0603782C:
    jsr @r12
    nop
    jsr @r10
    nop
    mov.l .L_write_system_save_06037858, r3
    jsr @r3
    nop
    bra .L_0603787C
    nop
    .2byte 0xFFFF
    .balign 4
.L_find_save_devices_06037840:
    .4byte find_save_devices
.L_save_cartridge_parts_06037844:
    .4byte save_cartridge_parts
.L_pool_06037848:
    .4byte SHARED_SAVE_FLAGS
.L_pack_save_0603784C:
    .4byte pack_save
.L_set_defaults_06037850:
    .4byte set_defaults
.L_write_cartridge_save_06037854:
    .4byte write_cartridge_save
.L_write_system_save_06037858:
    .4byte write_system_save
.L_unpack_save_0603785C:
    .4byte unpack_save
.L_save_cartridge_06037860:
    .4byte save_cartridge
.L_pool_06037864:
    .4byte 0x0000F111
.L_save_devices_06037868:
    .4byte save_devices
.L_0603786C:
    extu.b r11, r11
    tst r11, r11
    bt .L_06037876
    bra .L_06037878
    mov #0xC, r13
.L_06037876:
    mov #0x9, r13
.L_06037878:
    jsr @r12
    nop
.L_0603787C:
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
