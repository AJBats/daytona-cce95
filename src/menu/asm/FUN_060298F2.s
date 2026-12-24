/* FUN_060298F2: CCE's 060298F2-0602991B
 * Nothing in the program leads here. */
    .global FUN_060298F2
FUN_060298F2:
    mov #0x10, r3
    mov.l .L_pool_06029918, r7
    sts.l pr, @-r15
    bsr draw_time
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06029904:
    .2byte 0x1770
    .2byte 0xFFFF
    .balign 4
.L_pool_06029908:
    .4byte main_divide_unsigned
.L_pool_0602990C:
    .4byte main_modulo_unsigned
.L_divide_long_06029910:
    .4byte divide_long
.L_pool_06029914:
    .4byte main_divide_long
.L_pool_06029918:
    .4byte 0x25E60000
