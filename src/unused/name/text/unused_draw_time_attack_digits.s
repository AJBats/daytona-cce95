/* unused_draw_time_attack_digits: CCE's 0602D438-0602D485
 * Draws a string with draw_time_attack_digit. */
    .global unused_draw_time_attack_digits
unused_draw_time_attack_digits:
    mov.l r14, @-r15
    mov r5, r0
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r0, @(8, r15)
    mov.b r6, @r15
    mov.l r7, @(4, r15)
    bra .L_0602D470
    mov #0x0, r14
.L_0602D450:
    mov.b @(8, r15), r0
    mov r14, r12
    mov.l @(28, r15), r3
    extu.b r0, r0
    mov.l r3, @-r15
    shll r12
    mov.l @(8, r15), r7
    add r0, r12
    mov.b @(4, r15), r0
    mov r12, r5
    mov r0, r6
    mov r13, r0
    bsr FUN_0602D3CC
    mov.b @(r0, r14), r4
    add #0x4, r15
    add #0x1, r14
.L_0602D470:
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    tst r2, r2
    bf .L_0602D450
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
