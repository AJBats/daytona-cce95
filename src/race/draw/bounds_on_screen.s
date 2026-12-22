/* bounds_on_screen: CCE's 06046BF4-06046C13
 * T = the box from polygon_bounds is wholly on the screen. */
    .global bounds_on_screen
bounds_on_screen:
    exts.w r0, r5
    swap.w r0, r0
    exts.w r0, r0
    cmp/ge r0, r2
    bt .L_06046C0E
    neg r0, r0
    cmp/gt r1, r0
    bt .L_06046C0E
    cmp/ge r5, r4
    bt .L_06046C0E
    neg r5, r5
    rts
    cmp/gt r3, r5
.L_06046C0E:
    rts
    nop
    nop
