/* unpack_unlocks: CCE's 0602E862-0602E8F3
 * The same code as the backup program's unpack_unlocks.
 * Nothing in the program leads here. */
    .global unpack_unlocks
    /* == Ultimate: save_ext_name == */
unpack_unlocks:
    mov.l .L_load_place_0602E86C, r4
    mov.l .L_pool_0602E870, r0
    jmp @r0
    nop
    .balign 4
.L_load_place_0602E86C:
    .4byte load_place
.L_pool_0602E870:
    .4byte main_ext_unpack  /* ext_unpack */
.L_ghosts_differ_0602E8B4:
    .4byte ghosts_differ
.L_ghosts_sum_right_0602E8B8:
    .4byte ghosts_sum_right
.L_read_ghosts_0602E8BC:
    .4byte read_ghosts
.L_pool_0602E8C0:
    .4byte STORED_GHOSTS
.L_pool_0602E8C4:
    .4byte STORED_GHOST_2
.L_pool_0602E8C8:
    .4byte STORED_GHOST_3
.L_pool_0602E8CC:
    .4byte STORED_GHOST_4
.L_pool_0602E8D0:
    .4byte STORED_GHOST_5
.L_pack_ghost_0602E8D4:
    .4byte pack_ghost
.L_write_ghost_0602E8D8:
    .4byte write_ghost
