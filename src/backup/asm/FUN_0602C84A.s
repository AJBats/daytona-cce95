/* FUN_0602C84A: CCE's 0602C84A-0602C873
 * Nothing in the program leads here. */
    .global FUN_0602C84A
FUN_0602C84A:
    mov #0x10, r3
    mov.l .L_pool_0602C870, r7
    sts.l pr, @-r15
    bsr unused_draw_time
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602C85C:
    .2byte 0x1770
    .2byte 0xFFFF
    .balign 4
.L_pool_0602C860:
    .4byte main_divide_unsigned
.L_pool_0602C864:
    .4byte main_modulo_unsigned
.L_unused_divide_long_0602C868:
    .4byte unused_divide_long
.L_pool_0602C86C:
    .4byte main_divide_long
.L_pool_0602C870:
    .4byte 0x25E60000
