/* FUN_0602D688: CCE's 0602D688-0602D693
 * Nothing in the program leads here. */
    .global FUN_0602D688
FUN_0602D688:
    mov.l .L_pool_0602D690, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_pool_0602D690:
    .4byte LIB_TEXTURE_SPACE
