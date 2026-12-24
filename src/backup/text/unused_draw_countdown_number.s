/* unused_draw_countdown_number: CCE's 0602CC9E-0602CCE1
 * Draws r4 with draw_countdown_digits. */
    .global unused_draw_countdown_number
unused_draw_countdown_number:
    extu.b r4, r1
    mov.l .L_pool_0602CD9C, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r1, @r15
    jsr @r3
    mov #0xA, r0
    mov r0, r4
    mov r15, r14
    add #0x4, r14
    extu.b r4, r0
    tst r0, r0
    bt/s .L_0602CCC2
    mov r14, r7
    add #0x30, r4
    bra .L_0602CCC6
    mov.b r4, @r7
.L_0602CCC2:
    mov #0x20, r2
    mov.b r2, @r7
.L_0602CCC6:
    mov.l @r15, r1
    mov.l .L_unused_divide_long_0602CDA0, r3
    jsr @r3
    mov #0xA, r0
    add #0x30, r0
    mov.b r0, @(1, r14)
    mov #0x0, r0
    mov.b r0, @(2, r14)
    bsr unused_draw_countdown_digits
    mov r14, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
