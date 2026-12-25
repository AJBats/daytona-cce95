/* unused_draw_two_digits_spaced: CCE's 0602C45C-0602C4A3
 * draw_two_digits with a space for a leading 0. */
    .global unused_draw_two_digits_spaced
unused_draw_two_digits_spaced:
    mov.l r14, @-r15
    extu.b r4, r1
    mov.l .L_pool_0602C524, r3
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
    bt/s .L_0602C480
    mov r14, r1
    add #0x30, r4
    bra .L_0602C484
    mov.b r4, @r1
.L_0602C480:
    mov #0x20, r2
    mov.b r2, @r1
.L_0602C484:
    mov.l @r15, r1
    mov.l .L_unused_divide_long_0602C528, r3
    jsr @r3
    mov #0xA, r0
    add #0x30, r0
    mov.b r0, @(1, r14)
    mov #0x0, r0
    mov.b r0, @(2, r14)
    mov.l @(16, r15), r3
    mov.l r3, @-r15
    bsr unused_draw_text
    mov r14, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
