/* FUN_0602D96A: CCE's 0602D96A-0602D993
 * Nothing in the program leads here. */
    .global FUN_0602D96A
FUN_0602D96A:
    mov #0x10, r3
    mov.l .L_pool_0602D990, r7
    sts.l pr, @-r15
    bsr draw_time
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602D97C:
    .2byte 0x1770
    .2byte 0xFFFF
    .balign 4
.L_pool_0602D980:
    .4byte main_divide_unsigned
.L_pool_0602D984:
    .4byte main_modulo_unsigned
.L_divide_long_0602D988:
    .4byte divide_long
.L_pool_0602D98C:
    .4byte main_divide_long
.L_pool_0602D990:
    .4byte 0x25E60000
