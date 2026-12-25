/* unused_triangle_to_screen: CCE's 0602ED80-0602EE9B
 * quad_to_screen for a triangle. */
    .global unused_triangle_to_screen
unused_triangle_to_screen:
    tst #0x40, r0
    bt .L_0602EDC0
    sts.l pr, @-r15
    bsr unused_polygon_bounds
    mov.l @(0, r12), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_0602EDD0
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_0602EDE8
    bsr unused_bounds_in_guard_band
    mov.l @(16, r14), r0
    bf .L_0602EDC4
    mov.l @(16, r14), r1
    mov.l @(20, r14), r2
    mov #0x0, r9
    bsr unused_point_outside_bits
    mov r10, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r11, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r12, r4
    extu.b r9, r0
    shll8 r9
    or r0, r9
    mov r12, r13
    lds.l @r15+, pr
    bra unused_guard_band_clip
    mov #0x3, r4
.L_0602EDC0:
    bra FUN_0602EE48
    nop
.L_0602EDC4:
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr unused_triangle_as_quad
    mov.b @(128, gbr), r0
    bra .L_0602F8E8
    lds.l @r15+, pr
.L_0602EDD0:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr unused_store_corners
    mov.b @(128, gbr), r0
    lds.l @r15+, pr
    rts
    nop
    nop
.L_0602EDE8:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_0602EDF0:
    sts.l pr, @-r15
    bsr unused_quad_bounds
    mov.l @(0, r13), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_0602EE28
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_0602EE40
    mov.l @(24, gbr), r0
    exts.w r0, r2
    swap.w r0, r0
    exts.w r0, r1
    mov #0x0, r9
    bsr unused_point_outside_bits
    mov r10, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r11, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r12, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r13, r4
    bra unused_cut_to_screen
    lds.l @r15+, pr
    nop
.L_0602EE28:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr unused_store_corners
    mov.b @(128, gbr), r0
    lds.l @r15+, pr
    rts
    nop
    nop
.L_0602EE40:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
FUN_0602EE48:
    sts.l pr, @-r15
    bsr unused_polygon_bounds
    mov.l @(0, r12), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_0602EE80
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_0602EE94
    mov.l @(24, gbr), r0
    exts.w r0, r2
    swap.w r0, r0
    exts.w r0, r1
    mov #0x0, r9
    bsr unused_point_outside_bits
    mov r10, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r11, r4
    shll8 r9
    bsr unused_point_outside_bits
    mov r12, r4
    extu.b r9, r0
    shll8 r9
    or r0, r9
    mov r12, r13
    bra unused_cut_to_screen
    lds.l @r15+, pr
.L_0602EE80:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    mov.b @(128, gbr), r0
    bra unused_store_corners
    lds.l @r15+, pr
    nop
.L_0602EE94:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
