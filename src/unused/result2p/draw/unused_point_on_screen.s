/* unused_point_on_screen: CCE's 0602C194-0602C1B3
 * T = the screen point in r1 is on the screen. */
    .global unused_point_on_screen
unused_point_on_screen:
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/gt r3, r1
    bt .L_0602C1AE
    neg r3, r0
    cmp/gt r1, r0
    bt .L_0602C1AE
    cmp/gt r4, r2
    bt .L_0602C1AE
    neg r4, r0
    rts
    cmp/gt r2, r0
.L_0602C1AE:
    rts
    nop
    nop
