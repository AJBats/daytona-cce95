/* FUN_06038504: CCE's 06038504-06038523
 * Nothing in the program leads here. */
    .global FUN_06038504
FUN_06038504:
    mov.b r0, @r1
    mov.l .L_pool_06038520, r1
    mov.l @(4, r1), r4
    bra unused_draw_model
    mov.l @(8, r1), r5
    .2byte 0x0000
    .balign 4
.L_pool_06038510:
    .4byte 0x26003F00
.L_DAT_060578F8_06038514:
    .4byte DAT_060578F8
.L_pool_06038518:
    .4byte 0x21000000
    .byte 0xFF, 0xFF, 0xFE, 0x92
    .balign 4
.L_pool_06038520:
    .4byte 0x06003F00
