/* impact_ticks_step: CCE's 06037D58-06037D73
 * Counts down CAR_IMPACT_TICKS; at the end the car travels the way it points. */
    .global impact_ticks_step
impact_ticks_step:
    mov r4, r3
    mov.w .L_CAR_IMPACT_TICKS_06037D86, r0
    mov.w @(r0, r3), r4
    tst r4, r4
    bt .L_06037D6E
    add #-0x1, r4
    tst r4, r4
    bf/s .L_06037D6E
    mov.w r4, @(r0, r3)
    mov.l @(CAR_HEADING, r3), r5
    mov.l r5, @(CAR_TRAVEL, r3)
.L_06037D6E:
    rts
    nop
    nop
