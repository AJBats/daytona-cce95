/* unused_quad_to_screen: CCE's 0603972C-0603976F
 * Fits a quad that may reach off the screen: on the screen it goes as it is, off it it's dropped,
 * and one in between is left to VDP1 to clip if it isn't too big, else cut by guard_band_clip. A
 * polygon whose bit 0x40 is clear is cut to the screen by quad_cut_to_screen. */
    .global unused_quad_to_screen
unused_quad_to_screen:
    tst #0x40, r0
    bt .L_0603976C
    sts.l pr, @-r15
    bsr unused_quad_bounds
    mov.l @(0, r13), r1
    bsr unused_bounds_on_screen
    mov.l @(24, gbr), r0
    bf .L_06039794
    bsr unused_bounds_touch_screen
    mov.l @(24, gbr), r0
    bt .L_060397B4
    bsr unused_bounds_in_guard_band
    mov.l @(16, r14), r0
    bf .L_0603977C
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
    shll8 r9
    bsr unused_point_outside_bits
    mov r13, r4
    lds.l @r15+, pr
    bra FUN_06039BAE
    mov #0x4, r4
    nop
.L_0603976C:
    bra .L_06039830
    nop
