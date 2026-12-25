/* unused_triangle_to_screen: CCE's 060397C0-060398DB
 * quad_to_screen for a triangle. */
    .global unused_triangle_to_screen
unused_triangle_to_screen:
    tst #0x40, r0
    bt .L_06039800
    sts.l pr, @-r15
    bsr unused_polygon_bounds
    mov.l @(0, r12), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06039810
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06039828
    bsr unused_bounds_in_guard_band
    mov.l @(16, r14), r0
    bf .L_06039804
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
    bra guard_band_clip
    mov #0x3, r4
.L_06039800:
    bra FUN_06039888
    nop
.L_06039804:
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr unused_triangle_as_quad
    mov.b @(128, gbr), r0
    bra .L_0603A328
    lds.l @r15+, pr
.L_06039810:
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
.L_06039828:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_06039830:
    sts.l pr, @-r15
    bsr unused_quad_bounds
    mov.l @(0, r13), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06039868
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06039880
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
    bra cut_to_screen
    lds.l @r15+, pr
    nop
.L_06039868:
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
.L_06039880:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
FUN_06039888:
    sts.l pr, @-r15
    bsr unused_polygon_bounds
    mov.l @(0, r12), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_060398C0
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_060398D4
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
    bra cut_to_screen
    lds.l @r15+, pr
.L_060398C0:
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
.L_060398D4:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
