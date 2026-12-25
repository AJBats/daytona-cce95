/* unused_bounds_in_guard_band: CCE's 0602EF74-0602EF8F
 * T = the box from polygon_bounds is within the larger area around the screen that is left to VDP1
 * to clip. */
    .global unused_bounds_in_guard_band
unused_bounds_in_guard_band:
    cmp/ge r0, r2
    bt .L_0602EF8A
    neg r0, r0
    cmp/ge r1, r0
    bt .L_0602EF8A
    mov.l @(20, r14), r0
    cmp/ge r0, r4
    bt .L_0602EF8A
    neg r0, r0
    rts
    cmp/ge r3, r0
.L_0602EF8A:
    rts
    nop
    nop
