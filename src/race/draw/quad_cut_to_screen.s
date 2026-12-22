/* quad_cut_to_screen: CCE's 06046A90-06046AE7
 * Fits a quad that may reach off the screen, cutting it exactly at the screen's edges. */
    .global quad_cut_to_screen
quad_cut_to_screen:
    sts.l pr, @-r15
    bsr quad_bounds
    mov.l @(0, r13), r1
    bsr bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06046AC8
    bsr bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06046AE0
    mov.l @(24, gbr), r0
    exts.w r0, r2
    swap.w r0, r0
    exts.w r0, r1
    mov #0x0, r9
    bsr point_outside_bits
    mov r10, r4
    shll8 r9
    bsr point_outside_bits
    mov r11, r4
    shll8 r9
    bsr point_outside_bits
    mov r12, r4
    shll8 r9
    bsr point_outside_bits
    mov r13, r4
    bra cut_to_screen
    lds.l @r15+, pr
    nop
.L_06046AC8:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr store_corners
    mov.b @(128, gbr), r0
    lds.l @r15+, pr
    rts
    nop
    nop
.L_06046AE0:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
