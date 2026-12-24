/* draw_time_attack_one: CCE's 06029822-06029849
 * Draws r4 as one digit with draw_time_attack_digits. */
    .global draw_time_attack_one
draw_time_attack_one:
    extu.b r4, r1
    mov.l .L_divide_long_06029910, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov r15, r14
    jsr @r3
    mov #0xA, r0
    add #0x30, r0
    mov.b r0, @r14
    mov #0x0, r0
    mov.b r0, @(1, r14)
    mov.l @(12, r15), r3
    mov.l r3, @-r15
    bsr draw_time_attack_digits
    mov r14, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
