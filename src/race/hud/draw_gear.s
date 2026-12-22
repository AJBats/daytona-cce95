/* draw_gear: CCE's 0602DD42-0602DD4F
 * Shows the gear. */
    .global draw_gear
draw_gear:
    extu.b r4, r0
    mov.l .L_pool_0602DDB0, r1
    shll r0
    mov.l .L_pool_0602DDB4, r2
    mov.w @(r0, r1), r3
    rts
    mov.w r3, @r2
