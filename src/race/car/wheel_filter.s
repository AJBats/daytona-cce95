/* wheel_filter: ours, not in CCE
 * Eases the front wheels' angle to the steering. */

/* Ultimate, wheel_filter:
 * Front wheel angle filter, pad (CCE 0604D780, DUSA 0602F0E8), converted to 30 Hz.
 *
 * DUSA, 20 Hz: wheel = (steer << 8 + wheel) / 2, half the gap left per tick.
 * CCE kept the halving at 30 Hz, so its wheel follows the steering faster.
 * 30 Hz: (1/2)^(2/3) = 0.630 of the gap left, so wheel += (t - wheel) x 0.370.
 * CCE has no room for the multiply in place; its pad path now calls this
 * (r0 = car; keeps r0).
 *
 * Cave: after the rotation routines in the dead function at 06032918.
 */

    .balign 4
    /* == Ultimate: wheel_filter == */
wheel_filter_wheel_pad:
    mov.w .L_wpool_wheel_filter_steer, r1
    mov.l @(r0, r1), r2
    shll8 r2  /* t = scaled steer << 8 */
    mov.w .L_wpool_wheel_filter_wheel, r3
    mov.l @(r0, r3), r4  /* wheel */
    sub r4, r2
    mov.l .L_pool_wheel_filter_k, r1
    dmuls.l r1, r2
    sts mach, r1
    sts macl, r2
    xtrct r1, r2  /* (t - wheel) x 0.370 */
    add r4, r2
    rts
    mov.l r2, @(r0, r3)
.L_wpool_wheel_filter_steer:
    .2byte CAR_STEER
.L_wpool_wheel_filter_wheel:
    .2byte CAR_WHEEL_ANGLE
    .balign 4
.L_pool_wheel_filter_k:
    .4byte 0x00005EBB  /* 1 - 0.5^(2/3) = 0.370040, x 65536 */
    .balign 4
