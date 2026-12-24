/* clear_car_bars: CCE's 06030104-06030147
 * Clears the three rows of draw_car_bars. */
    .global clear_car_bars
clear_car_bars:
    mov.l r14, @-r15
    mov #0x29, r7
    mov.l r13, @-r15
    mov #0x23, r6
    mov.l .L_pool_060302E0, r14
    mov #0x27, r5
    mov.l r12, @-r15
    mov #0x60, r12
    mov.l .L_clear_box_060302D4, r13
    sts.l pr, @-r15
    mov.l r12, @-r15
    mov.l r14, @-r15
    jsr @r13
    mov #0x4, r4
    mov.l r12, @-r15
    mov #0x2F, r7
    mov.l r14, @-r15
    mov #0x23, r6
    mov #0x2D, r5
    jsr @r13
    mov #0x4, r4
    mov #0x35, r7
    mov.l r12, @-r15
    mov #0x23, r6
    mov.l r14, @-r15
    mov #0x33, r5
    jsr @r13
    mov #0x4, r4
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
