/* FUN_0602D664: CCE's 0602D664-0602D66F
 * Nothing in the program leads here. */
    .global FUN_0602D664
FUN_0602D664:
    mov.l .L_pool_0602D66C, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_pool_0602D66C:
    .4byte LIB_MODEL_SPACE
