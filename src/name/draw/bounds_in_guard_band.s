/* bounds_in_guard_band: CCE's 06034D0C-06034D27
 * T = the box from polygon_bounds is within the larger area around the screen that is left to VDP1
 * to clip. */
    .global bounds_in_guard_band
bounds_in_guard_band:
    cmp/ge r0, r2
    bt .L_06034D22
    neg r0, r0
    cmp/ge r1, r0
    bt .L_06034D22
    mov.l @(20, r14), r0
    cmp/ge r0, r4
    bt .L_06034D22
    neg r0, r0
    rts
    cmp/ge r3, r0
.L_06034D22:
    rts
    nop
    nop
