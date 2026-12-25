/* load_saves: CCE's 06034ACE-06034CEB
 * Looks for the records and ghosts on the cartridge and in the console's memory, loads what can be
 * read, makes new files where there is room, and returns the number of the message to show, 0 for
 * none. The bits of 002FD72A say what will be saved: 0 records to the cartridge, 1 ghosts, 2
 * records to the console. */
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
    mov.l .L_find_save_devices_06034C9C, r3
    jsr @r3
    nop
    mov.l .L_save_cartridge_parts_06034CA0, r0
    mov #0x0, r4
    mov.w @r0, r0
    mov r4, r13
    extu.w r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06034AF8
    mov r4, r8
    bra .L_06034AFA
    mov #0x1, r11
.L_06034AF8:
    mov r4, r11
.L_06034AFA:
    extu.b r11, r0
    mov.l .L_pool_06034CA4, r14
    tst r0, r0
    mov.l .L_pack_save_06034CA8, r10
    mov.l .L_set_defaults_06034CAC, r12
    bf/s .L_06034B0C
    mov.b r4, @r14
    bra .L_06034C3A
    nop
.L_06034B0C:
    mov.l .L_write_cartridge_save_06034CB0, r9
    mov #0x0, r5
    bsr has_save_file
    mov #0x1, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034BB2
    mov.b @r14, r0
    or #0x1, r0
    bsr load_cartridge_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_06034B6E
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034B5E
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_06034B50
    jsr @r12
    mov #0x11, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_06034CB4, r3
    jsr @r3
    nop
    bra .L_06034B66
    nop
.L_06034B50:
    mov.l .L_unpack_save_06034CB8, r3
    jsr @r3
    nop
    jsr @r9
    nop
    bra .L_06034B74
    mov #0x12, r13
.L_06034B5E:
    jsr @r12
    mov #0x10, r13
    jsr @r10
    nop
.L_06034B66:
    jsr @r9
    nop
    bra .L_06034B74
    nop
.L_06034B6E:
    mov.l .L_unpack_save_06034CB8, r2
    jsr @r2
    nop
.L_06034B74:
    exts.w r13, r3
    tst r3, r3
    bf .L_06034C3C
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034B9C
    mov.b @r14, r0
    or #0x2, r0
    bsr load_ghosts
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_06034C3C
    bsr write_empty_ghosts
    nop
    bra .L_06034C3C
    nop
.L_06034B9C:
    mov.l .L_save_cartridge_06034CBC, r2
    mov.l .L_pool_06034CC0, r3
    mov.l @(16, r2), r1
    cmp/hs r3, r1
    bf .L_06034C26
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_06034C3C
    nop
.L_06034BB2:
    mov #0x1C, r0
    mov.l .L_save_cartridge_06034CBC, r2
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_06034C36
    mov.b @r14, r0
    mov #0x0, r5
    or #0x1, r0
    mov.b r0, @r14
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034BF8
    bsr load_system_save
    nop
    extu.b r0, r4
    tst r4, r4
    bt .L_06034BEA
    jsr @r12
    mov #0x8, r13
    jsr @r10
    nop
    mov.l .L_write_system_save_06034CB4, r3
    jsr @r3
    nop
    bra .L_06034BF0
    nop
.L_06034BEA:
    mov.l .L_unpack_save_06034CB8, r3
    jsr @r3
    nop
.L_06034BF0:
    jsr @r9
    nop
    bra .L_06034C04
    nop
.L_06034BF8:
    jsr @r12
    nop
    jsr @r10
    nop
    jsr @r9
    nop
.L_06034C04:
    mov #0x1, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034C1C
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_06034C3C
    nop
.L_06034C1C:
    mov.l .L_save_cartridge_06034CBC, r3
    mov.l .L_pool_06034CC0, r2
    mov.l @(16, r3), r1
    cmp/hs r2, r1
    bt .L_06034C2A
.L_06034C26:
    bra .L_06034C3C
    mov #0xE, r13
.L_06034C2A:
    mov.b @r14, r0
    or #0x2, r0
    bsr write_empty_ghosts
    mov.b r0, @r14
    bra .L_06034C3C
    nop
.L_06034C36:
    bra .L_06034C3C
    mov #0x1, r8
.L_06034C3A:
    mov #0x1, r8
.L_06034C3C:
    extu.b r8, r8
    tst r8, r8
    bt .L_06034CD8
    mov #0x0, r5
    bsr has_save_file
    mov r5, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06034C70
    mov.b @r14, r0
    or #0x4, r0
    bsr load_system_save
    mov.b r0, @r14
    extu.b r0, r4
    tst r4, r4
    bt .L_06034C60
    bra .L_06034C88
    mov #0x8, r13
.L_06034C60:
    mov.l .L_unpack_save_06034CB8, r3
    jsr @r3
    nop
    extu.b r11, r11
    tst r11, r11
    bt .L_06034CD8
    bra .L_06034CD8
    mov #0xB, r13
.L_06034C70:
    mov.l .L_save_devices_06034CC4, r2
    mov #0x1C, r0
    mov.b @(r0, r2), r0
    tst r0, r0
    bt .L_06034CC8
    extu.b r11, r11
    mov.b @r14, r0
    tst r11, r11
    or #0x4, r0
    bt/s .L_06034C88
    mov.b r0, @r14
    mov #0xB, r13
.L_06034C88:
    jsr @r12
    nop
    jsr @r10
    nop
    mov.l .L_write_system_save_06034CB4, r3
    jsr @r3
    nop
    bra .L_06034CD8
    nop
    .2byte 0xFFFF
    .balign 4
.L_find_save_devices_06034C9C:
    .4byte find_save_devices
.L_save_cartridge_parts_06034CA0:
    .4byte save_cartridge_parts
.L_pool_06034CA4:
    .4byte SHARED_SAVE_FLAGS
.L_pack_save_06034CA8:
    .4byte pack_save
.L_set_defaults_06034CAC:
    .4byte set_defaults
.L_write_cartridge_save_06034CB0:
    .4byte write_cartridge_save
.L_write_system_save_06034CB4:
    .4byte write_system_save
.L_unpack_save_06034CB8:
    .4byte unpack_save
.L_save_cartridge_06034CBC:
    .4byte save_cartridge
.L_pool_06034CC0:
    .4byte 0x0000F111
.L_save_devices_06034CC4:
    .4byte save_devices
.L_06034CC8:
    extu.b r11, r11
    tst r11, r11
    bt .L_06034CD2
    bra .L_06034CD4
    mov #0xC, r13
.L_06034CD2:
    mov #0x9, r13
.L_06034CD4:
    jsr @r12
    nop
.L_06034CD8:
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
