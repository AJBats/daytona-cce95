/* FUN_0602E862: CCE's 0602E862-0602E8F3
 * Nothing in the program leads here. */
    .global FUN_0602E862
    /* == Ultimate: save_ext_name == */
FUN_0602E862:
    mov.l .L_load_place_0602E86C, r4
    mov.l .L_pool_0602E870, r0
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_load_place_0602E86C:
    .4byte load_place
.L_pool_0602E870:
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
    mov.l .L_pool_0602E8E8, r3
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
    mov.l .L_pool_0602E8EC, r1
    rts
    mov.b r0, @r1
    .2byte 0xFFFF
    .balign 4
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
    .byte 0x00, 0x2F, 0xC0, 0x88, 0x00, 0x2F, 0xC0, 0x87
    .balign 4
    .4byte save_place
.L_pool_0602E8E8:
    .4byte 0x002FC089
.L_pool_0602E8EC:
    .4byte 0x002FC08A
    .4byte load_place
