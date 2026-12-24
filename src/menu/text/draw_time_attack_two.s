/* draw_time_attack_two: CCE's 0602984A-06029881
 * Draws r4 as two digits with draw_time_attack_digits. */
    .global draw_time_attack_two
draw_time_attack_two:
    extu.b r4, r1
    mov.l .L_pool_06029914, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r1, @r15
    mov r15, r14
    add #0x4, r14
    jsr @r3
    mov #0xA, r0
    add #0x30, r0
    mov.l .L_divide_long_06029910, r2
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
    bsr draw_time_attack_digits
    mov r14, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
