/* bounds_touch_screen: CCE's 06034CCC-06034CEB
 * T = the box from polygon_bounds is at least partly on the screen. */
    .global bounds_touch_screen
bounds_touch_screen:
    exts.w r0, r5
    swap.w r0, r0
    exts.w r0, r0
    cmp/ge r0, r1
    bt .L_06034CE6
    neg r0, r0
    cmp/gt r2, r0
    bt .L_06034CE6
    cmp/ge r5, r3
    bt .L_06034CE6
    neg r5, r5
    rts
    cmp/gt r4, r5
.L_06034CE6:
    rts
    nop
    nop
