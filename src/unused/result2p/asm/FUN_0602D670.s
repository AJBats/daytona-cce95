/* FUN_0602D670: CCE's 0602D670-0602D67B
 * Nothing in the program leads here. */
    .global FUN_0602D670
FUN_0602D670:
    mov.l .L_pool_0602D678, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_pool_0602D678:
    .4byte LIB_TEXTURE_SPACE
