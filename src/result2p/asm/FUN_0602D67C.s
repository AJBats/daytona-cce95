/* FUN_0602D67C: CCE's 0602D67C-0602D687
 * Nothing in the program leads here. */
    .global FUN_0602D67C
FUN_0602D67C:
    mov.l .L_pool_0602D684, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_pool_0602D684:
    .4byte LIB_MODEL_SPACE
