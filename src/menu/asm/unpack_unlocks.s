/* unpack_unlocks: CCE's 06037A72-06037B03
 * The same code as the backup program's unpack_unlocks.
 * Nothing in the program leads here. */
    .global unpack_unlocks
    /* == Ultimate: save_ext_slct == */
unpack_unlocks:
    mov.l .L_DAT_060539D0_06037A7C, r4
    mov.l .L_pool_06037A80, r0
    jmp @r0
    nop
    .balign 4
.L_DAT_060539D0_06037A7C:
    .4byte DAT_060539D0
.L_pool_06037A80:
    .4byte main_ext_unpack  /* ext_unpack */
.L_ghosts_differ_06037AC4:
    .4byte ghosts_differ
.L_ghosts_sum_right_06037AC8:
    .4byte ghosts_sum_right
.L_read_ghosts_06037ACC:
    .4byte read_ghosts
.L_pool_06037AD0:
    .4byte 0x00210F00
.L_pool_06037AD4:
    .4byte 0x00213F00
.L_pool_06037AD8:
    .4byte 0x00216F00
.L_pool_06037ADC:
    .4byte 0x00219F00
.L_pool_06037AE0:
    .4byte 0x0021CF00
.L_pack_ghost_06037AE4:
    .4byte pack_ghost
.L_write_ghost_06037AE8:
    .4byte write_ghost
