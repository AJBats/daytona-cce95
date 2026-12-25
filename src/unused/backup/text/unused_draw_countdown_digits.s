/* unused_draw_countdown_digits: CCE's 0602CC5C-0602CC9D
 * Draws a string with draw_countdown_digit. */
    .global unused_draw_countdown_digits
unused_draw_countdown_digits:
    mov.l r14, @-r15
    mov r5, r0
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.b r0, @(4, r15)
    mov.b r6, @r15
    bra .L_0602CC88
    mov #0x0, r14
.L_0602CC72:
    mov r14, r12
    mov.b @(4, r15), r0
    shll2 r12
    mov.b @r15, r6
    extu.b r0, r0
    add r0, r12
    mov r12, r5
    mov r13, r0
    bsr FUN_0602CBF6
    mov.b @(r0, r14), r4
    add #0x1, r14
.L_0602CC88:
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    tst r2, r2
    bf .L_0602CC72
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
