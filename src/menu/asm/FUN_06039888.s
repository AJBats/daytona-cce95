/* FUN_06039888: CCE's 06039888-060398DB
 * Nothing in the program leads here. */
    .global FUN_06039888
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
    bra FUN_06039C04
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
