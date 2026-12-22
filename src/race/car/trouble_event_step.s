/* trouble_event_step: CCE's 0603A614-0603A64F
 * Sets event 0x20 while the car flips, spins, scrapes, bounces or is being moved back, and clears
 * it otherwise. */
    .global trouble_event_step
trouble_event_step:
    mov.w .L_CAR_FLIP_0603A746, r0
    mov.l @(r0, r4), r1
    tst r1, r1
    bf .L_0603A63C
    mov.w .L_CAR_SPIN_OUT_0603A748, r0
    mov.l @(r0, r4), r1
    tst r1, r1
    bf .L_0603A63C
    mov.w .L_CAR_SCRAPE_TICKS_0603A74A, r0
    mov.w @(r0, r4), r1
    tst r1, r1
    bf .L_0603A63C
    mov.w .L_CAR_IMPACT_TICKS_0603A74C, r0
    mov.w @(r0, r4), r1
    tst r1, r1
    bf .L_0603A63C
    mov.w .L_wpool_0603A74E, r0
    mov.w @(r0, r4), r1
    tst r1, r1
    bt .L_0603A644
.L_0603A63C:
    mov.l @(CAR_EVENTS, r4), r0
    or #0x20, r0
    bra .L_0603A64C
    mov.l r0, @(CAR_EVENTS, r4)
.L_0603A644:
    mov.l @(CAR_EVENTS, r4), r2
    mov #-0x21, r3
    and r3, r2
    mov.l r2, @(CAR_EVENTS, r4)
.L_0603A64C:
    rts
    nop
