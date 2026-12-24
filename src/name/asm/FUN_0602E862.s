/* FUN_0602E862: CCE's 0602E862-0602E8F3
 * Nothing in the program leads here. */
    .global FUN_0602E862
    /* == Ultimate: save_ext_name == */
FUN_0602E862:
    mov.l .L_load_place_0602E86C, r4
    mov.l .L_pool_0602E870, r0
    jmp @r0
    nop
    .balign 4
.L_load_place_0602E86C:
    .4byte load_place
.L_pool_0602E870:
    .4byte main_ext_unpack  /* ext_unpack */
.L_FUN_0602B190_0602E8B4:
    .4byte FUN_0602B190
.L_FUN_0602B254_0602E8B8:
    .4byte FUN_0602B254
.L_FUN_0602B1E6_0602E8BC:
    .4byte FUN_0602B1E6
.L_pool_0602E8C0:
    .4byte 0x00210F00
.L_pool_0602E8C4:
    .4byte 0x00213F00
.L_pool_0602E8C8:
    .4byte 0x00216F00
.L_pool_0602E8CC:
    .4byte 0x00219F00
.L_pool_0602E8D0:
    .4byte 0x0021CF00
.L_pack_ghost_0602E8D4:
    .4byte pack_ghost
.L_write_ghost_0602E8D8:
    .4byte write_ghost
