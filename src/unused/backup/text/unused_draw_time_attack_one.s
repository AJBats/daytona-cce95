/* unused_draw_time_attack_one: CCE's 0602C77A-0602C7A1
 * Draws r4 as one digit with draw_time_attack_digits. */
    .global unused_draw_time_attack_one
unused_draw_time_attack_one:
    extu.b r4, r1
    mov.l .L_unused_divide_long_0602C868, r3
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
    bsr unused_draw_time_attack_digits
    mov r14, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
