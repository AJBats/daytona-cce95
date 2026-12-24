/* FUN_060298F2: CCE's 060298F2-0602991B
 * Nothing in the program leads here. */
    .global FUN_060298F2
FUN_060298F2:
    mov #0x10, r3
    mov.l .L_pool_06029918, r7
    sts.l pr, @-r15
    bsr FUN_06029798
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
    .4byte 0x06008B10
.L_pool_0602990C:
    .4byte 0x06008BB8
.L_divide_long_06029910:
    .4byte divide_long
.L_pool_06029914:
    .4byte 0x06008A5C
.L_pool_06029918:
    .4byte 0x25E60000
