/* unused_bounds_on_screen: CCE's 06039994-060399B3
 * T = the box from polygon_bounds is wholly on the screen. */
    .global unused_bounds_on_screen
unused_bounds_on_screen:
    exts.w r0, r5
    swap.w r0, r0
    exts.w r0, r0
    cmp/ge r0, r2
    bt .L_060399AE
    neg r0, r0
    cmp/gt r1, r0
    bt .L_060399AE
    cmp/ge r5, r4
    bt .L_060399AE
    neg r5, r5
    rts
    cmp/gt r3, r5
.L_060399AE:
    rts
    nop
    nop
