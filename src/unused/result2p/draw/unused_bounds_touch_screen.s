/* unused_bounds_touch_screen: CCE's 0602BFF0-0602C00F
 * T = the box from polygon_bounds is at least partly on the screen. */
    .global unused_bounds_touch_screen
unused_bounds_touch_screen:
    exts.w r0, r5
    swap.w r0, r0
    exts.w r0, r0
    cmp/ge r0, r1
    bt .L_0602C00A
    neg r0, r0
    cmp/gt r2, r0
    bt .L_0602C00A
    cmp/ge r5, r3
    bt .L_0602C00A
    neg r5, r5
    rts
    cmp/gt r4, r5
.L_0602C00A:
    rts
    nop
    nop
