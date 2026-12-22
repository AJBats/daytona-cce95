/* triangle_to_screen: CCE's 06046A20-06046A8F
 * quad_to_screen for a triangle. */
    .global triangle_to_screen
triangle_to_screen:
    tst #0x40, r0
    bt .L_06046A60
    sts.l pr, @-r15
    bsr polygon_bounds
    mov.l @(0, r12), r1
    bsr bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06046A70
    bsr bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06046A88
    bsr bounds_in_guard_band
    mov.l @(16, r14), r0
    bf .L_06046A64
    mov.l @(16, r14), r1
    mov.l @(20, r14), r2
    mov #0x0, r9
    bsr point_outside_bits
    mov r10, r4
    shll8 r9
    bsr point_outside_bits
    mov r11, r4
    shll8 r9
    bsr point_outside_bits
    mov r12, r4
    extu.b r9, r0
    shll8 r9
    or r0, r9
    mov r12, r13
    lds.l @r15+, pr
    bra guard_band_clip
    mov #0x3, r4
.L_06046A60:
    bra triangle_cut_to_screen
    nop
.L_06046A64:
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr triangle_as_quad
    mov.b @(128, gbr), r0
    bra polygon_first_corner
    lds.l @r15+, pr
.L_06046A70:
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
.L_06046A88:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
