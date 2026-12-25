/* unused_point_on_screen: CCE's 0602F0D8-0602F0F7
 * T = the screen point in r1 is on the screen. */
    .global unused_point_on_screen
unused_point_on_screen:
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/gt r3, r1
    bt .L_0602F0F2
    neg r3, r0
    cmp/gt r1, r0
    bt .L_0602F0F2
    cmp/gt r4, r2
    bt .L_0602F0F2
    neg r4, r0
    rts
    cmp/gt r2, r0
.L_0602F0F2:
    rts
    nop
    nop
