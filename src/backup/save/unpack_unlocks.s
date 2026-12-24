/* unpack_unlocks: CCE's 06034ECE-06034F5F
 * Unpacks the bits of 002FC087-002FC08A; the main program's ext_unpack takes our settings. */
    .global unpack_unlocks
    /* == Ultimate: save_ext_bkup == */
unpack_unlocks:
    mov.l .L_load_place_06034ED8, r4
    mov.l .L_pool_06034EDC, r0
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_load_place_06034ED8:
    .4byte load_place
.L_pool_06034EDC:
    .4byte main_ext_unpack  /* ext_unpack */
    mov r5, r3
    shar r3
    shar r3
    shar r3
    mov.b r3, @r2
    mov #0x7, r3
    mov.l @r4, r6
    mov #0x1F, r2
    add #0x1, r6
    and r3, r5
    mov.l r6, @r4
    shll2 r5
    mov.l .L_pool_06034F54, r3
    add #-0x1, r6
    mov.b @r6, r6
    extu.b r6, r1
    shlr2 r1
    shlr2 r1
    shlr r1
    or r1, r5
    mov.b r5, @r0
    and r2, r6
    mov.b r6, @r3
    mov.l @r4, r1
    add #0x1, r1
    mov.l r1, @r4
    add #-0x1, r1
    mov.b @r1, r0
    mov.l .L_pool_06034F58, r1
    rts
    mov.b r0, @r1
    .2byte 0xFFFF
    .balign 4
.L_ghosts_differ_06034F20:
    .4byte ghosts_differ
.L_ghosts_sum_right_06034F24:
    .4byte ghosts_sum_right
.L_read_ghosts_06034F28:
    .4byte read_ghosts
.L_pool_06034F2C:
    .4byte 0x00210F00
.L_pool_06034F30:
    .4byte 0x00213F00
.L_pool_06034F34:
    .4byte 0x00216F00
.L_pool_06034F38:
    .4byte 0x00219F00
.L_pool_06034F3C:
    .4byte 0x0021CF00
.L_pack_ghost_06034F40:
    .4byte pack_ghost
.L_write_ghost_06034F44:
    .4byte write_ghost
    .byte 0x00, 0x2F, 0xC0, 0x88, 0x00, 0x2F, 0xC0, 0x87
    .balign 4
    .4byte save_place
.L_pool_06034F54:
    .4byte 0x002FC089
.L_pool_06034F58:
    .4byte 0x002FC08A
    .4byte load_place
