/* draw_two_digits: CCE's 060294CC-06029503
 * Draws r4 as two digits with draw_text. */
    .global draw_two_digits
draw_two_digits:
    mov.l r14, @-r15
    extu.b r4, r1
    mov.l .L_pool_060295CC, r3
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r1, @r15
    add #0x4, r14
    jsr @r3
    mov #0xA, r0
    mov.l .L_divide_long_060295D0, r2
    add #0x30, r0
    mov.b r0, @r14
    mov.l @r15, r1
    jsr @r2
    mov #0xA, r0
    add #0x30, r0
    mov.b r0, @(1, r14)
    mov #0x0, r0
    mov.b r0, @(2, r14)
    mov.l @(16, r15), r3
    mov.l r3, @-r15
    bsr draw_text
    mov r14, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
