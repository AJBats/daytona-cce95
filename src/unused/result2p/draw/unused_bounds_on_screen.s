/* unused_bounds_on_screen: CCE's 0602C010-0602C02F
 * T = the box from polygon_bounds is wholly on the screen. */
    .global unused_bounds_on_screen
unused_bounds_on_screen:
    exts.w r0, r5
    swap.w r0, r0
    exts.w r0, r0
    cmp/ge r0, r2
    bt .L_0602C02A
    neg r0, r0
    cmp/gt r1, r0
    bt .L_0602C02A
    cmp/ge r5, r4
    bt .L_0602C02A
    neg r5, r5
    rts
    cmp/gt r3, r5
.L_0602C02A:
    rts
    nop
    nop
