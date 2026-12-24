/* unused_draw_model_on_slave: CCE's 060384D8-06038503
 * Has the slave CPU draw a model. Only its own unused call reaches it. */
    .global unused_draw_model_on_slave
unused_draw_model_on_slave:
    mov.l .L_pool_06038510, r3
    mov.l @(0, r3), r0
    tst r0, r0
    bf unused_draw_model
    mov.l .L_DAT_060578F8_06038514, r2
    mov r4, r1
    mov #0xC, r7
.L_060384E6:
    mov.l @r1+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_060384E6
    add #0x4, r2
    mov.l .L_DAT_060578F8_06038514, r1
    mov.l r1, @(4, r3)
    mov.l r5, @(8, r3)
    mova DAT_06038500, r0
    mov.l r0, @(0, r3)
    mov.l .L_pool_06038518, r1
    rts
    mov.w r0, @r1
    .balign 4
DAT_06038500:
    .byte 0xD1, 0x06, 0xE0, 0x11
