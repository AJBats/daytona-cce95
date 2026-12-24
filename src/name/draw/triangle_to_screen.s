/* triangle_to_screen: CCE's 06034B18-06034C33
 * quad_to_screen for a triangle. */
    .global triangle_to_screen
triangle_to_screen:
    tst #0x40, r0
    bt .L_06034B58
    sts.l pr, @-r15
    bsr polygon_bounds
    mov.l @(0, r12), r1
    bsr bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06034B68
    bsr bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06034B80
    bsr bounds_in_guard_band
    mov.l @(16, r14), r0
    bf .L_06034B5C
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
.L_06034B58:
    bra FUN_06034BE0
    nop
.L_06034B5C:
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr triangle_as_quad
    mov.b @(128, gbr), r0
    bra .L_06035680
    lds.l @r15+, pr
.L_06034B68:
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
.L_06034B80:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_06034B88:
    sts.l pr, @-r15
    bsr quad_bounds
    mov.l @(0, r13), r1
    bsr bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06034BC0
    bsr bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06034BD8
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
.L_06034BC0:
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
.L_06034BD8:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
FUN_06034BE0:
    sts.l pr, @-r15
    bsr polygon_bounds
    mov.l @(0, r12), r1
    bsr bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06034C18
    bsr bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_06034C2C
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
    extu.b r9, r0
    shll8 r9
    or r0, r9
    mov r12, r13
    bra cut_to_screen
    lds.l @r15+, pr
.L_06034C18:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    mov.b @(128, gbr), r0
    bra store_corners
    lds.l @r15+, pr
    nop
.L_06034C2C:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
