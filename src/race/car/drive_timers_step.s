/* drive_timers_step: CCE's 0604D758-0604D77F
 * Counts down the wheelspin and brake-lock timers, and a third at 0xA8. */
    .global drive_timers_step
drive_timers_step:
    mov.w .L_CAR_WHEELSPIN_TIMER_0604D7A4, r1
    mov.w @(r0, r1), r2
    tst r2, r2
    bt .L_0604D764
    add #-0x1, r2
    mov.w r2, @(r0, r1)
.L_0604D764:
    mov.w .L_CAR_BRAKE_LOCK_TIMER_0604D7A6, r1
    mov.w @(r0, r1), r2
    tst r2, r2
    bt .L_0604D770
    add #-0x1, r2
    mov.w r2, @(r0, r1)
.L_0604D770:
    mov.w .L_wpool_0604D7A8, r1
    mov.l @(r0, r1), r2
    tst r2, r2
    bt .L_0604D77C
    add #-0x1, r2
    mov.l r2, @(r0, r1)
.L_0604D77C:
    rts
    nop
