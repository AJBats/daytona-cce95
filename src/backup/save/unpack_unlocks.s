/* unpack_unlocks: CCE's 06034ECE-06034F5F
 * Unpacks the bits of 002FC087-002FC08A; the main program's ext_unpack takes our settings. */
    .global unpack_unlocks
    /* == Ultimate: save_ext_bkup == */
unpack_unlocks:
    mov.l .L_load_place_06034ED8, r4
    mov.l .L_pool_06034EDC, r0
    jmp @r0
    nop
    .balign 4
.L_load_place_06034ED8:
    .4byte load_place
.L_pool_06034EDC:
    .4byte main_ext_unpack  /* ext_unpack */
.L_ghosts_differ_06034F20:
    .4byte ghosts_differ
.L_ghosts_sum_right_06034F24:
    .4byte ghosts_sum_right
.L_read_ghosts_06034F28:
    .4byte read_ghosts
.L_pool_06034F2C:
    .4byte STORED_GHOSTS
.L_pool_06034F30:
    .4byte STORED_GHOST_2
.L_pool_06034F34:
    .4byte STORED_GHOST_3
.L_pool_06034F38:
    .4byte STORED_GHOST_4
.L_pool_06034F3C:
    .4byte STORED_GHOST_5
.L_pack_ghost_06034F40:
    .4byte pack_ghost
.L_write_ghost_06034F44:
    .4byte write_ghost
