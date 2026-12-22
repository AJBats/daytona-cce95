/* start_brake_lock_timer: CCE's 06035B0E-06035B2F
 * Starts CAR_BRAKE_LOCK_TIMER, shorter when the car is moving, and not at 1 to 20 km/h. */
    .global start_brake_lock_timer
start_brake_lock_timer:
    mov.w .L_CAR_BRAKE_LOCK_TIMER_06035C0A, r7
    mov.w @(r0, r7), r3
    mov #0x4, r4
    cmp/gt r4, r3
    bt .L_06035B2C
    mov.l @(CAR_KMH, r0), r3
    mov #0x14, r4
    cmp/ge r3, r4
    bt .L_06035B2C
    mov #0xF, r4
    tst r3, r3
    bt .L_06035B2A
    mov #0x8, r5
    sub r5, r4
.L_06035B2A:
    mov.w r4, @(r0, r7)
.L_06035B2C:
    rts
    nop
