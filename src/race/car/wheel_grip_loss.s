/* wheel_grip_loss: ours, not in CCE
 * The high-speed grip loss, the wheel's kind and the way to the pad's. */

    .balign 4
    /* From the core step's start (r0 = r14 = car, r7 = the grip-loss timer */
    /* +0x176, r10 = slip rate +0x44, r11 = 0x18E, the countdown's field). */
    /* DUSA's analog grip loss (0602D08A), 20 Hz: if the timer is out, km/h >= */
    /* 260, |slip angle| <= 0x300 and |slip rate| > 0x2E0: n = clamp(excess, 4, */
    /* 15). Then while n > 0: n -= 1 (3 while +0x11C < 0), grip *= (15 - n)/15. */
    /* The pad's: km/h >= 240, +0x40 set, grip <= 0x6800, |slip rate| > 0x2F8, */
    /* n up to 10, -3 while +0x11C = 0, divisor 10. At 30 Hz as the pad's is */
    /* (patches/high_speed_grip_loss.s): slip rate x 2/3 (0x1EB), counts and */
    /* divisor x 3/2 (6 to 22, 22.5). Neither DUSA core floors n at 0, so a */
    /* countdown that ends below 0 gives a last tick over 1 (16/15 or 17/15, */
    /* 23.5/22.5 or 24.5/22.5 here). The flag in +0x30 is CCE's, as in the pad's. */
wheel_hs_select:
    bsr steering_choice_steer_model  /* steer_model (patches/steering_choice.s): T for the wheel's */
    nop
    bt/s wheel_hs_wheel
    mov r14, r0  /* the car again */
    cmp/pl r7
    bf wheel_hs_pad_onset
    bra .L_06035FD0  /* the pad's countdown */
    nop
wheel_hs_pad_onset:
    bra DAT_06035F5A  /* the pad's onset */
    nop
wheel_hs_wheel:
    cmp/pl r7
    bt wheel_hs_count
    mov.l @(CAR_KMH, r0), r7  /* km/h */
    mov.w .L_wpool_wheel_hs_kmh, r8
    cmp/gt r7, r8
    bt wheel_hs_count
    mov.w .L_wpool_wheel_slip_angle, r2
    mov.l @(r0, r2), r9
    mov.w .L_wpool_wheel_hs_angle, r5
    neg r5, r6
    cmp/gt r5, r9
    bt wheel_hs_count
    cmp/gt r9, r6
    bt wheel_hs_count
    mov.w .L_wpool_wheel_hs_rate, r3
    neg r3, r4
    mov r10, r8
    cmp/gt r3, r10
    bt wheel_hs_over
    cmp/ge r4, r10
    bt wheel_hs_count
    neg r8, r8
wheel_hs_over:
    sub r3, r8  /* the excess */
    mov #6, r1
    cmp/gt r1, r8
    bt wheel_hs_cap
    bra wheel_hs_onset
    mov r1, r8
wheel_hs_cap:
    mov #22, r2
    cmp/gt r8, r2
    bt wheel_hs_onset
    mov r2, r8
wheel_hs_onset:
    mov.l @(CAR_EVENTS, r0), r1
    mov #2, r3
    or r3, r1
    mov.l r1, @(CAR_EVENTS, r0)
    mov.w r8, @(r0, r11)
wheel_hs_count:
    mov.w @(r0, r11), r3
    cmp/pl r3
    bf wheel_hs_none
    mov.w .L_wpool_wheel_rear_field, r1  /* +0xC4, DUSA's +0x11C */
    mov.l @(r0, r1), r4
    cmp/pz r4
    bt wheel_hs_one
    add #-2, r3
wheel_hs_one:
    add #-1, r3
    mov.l @(CAR_EVENTS, r0), r2
    mov #2, r4
    or r4, r2
    mov.l r2, @(CAR_EVENTS, r0)
    mov.w r3, @(r0, r11)
    mov.l .L_pool_wheel_hs_divisor, r4
    bra DAT_06035FF4  /* the pad's grip scaling, with this divisor */
    nop
wheel_hs_none:
    bra .L_06036026
    nop
.L_wpool_wheel_hs_kmh:
    .2byte 0x0104
.L_wpool_wheel_slip_angle:
    .2byte CAR_REAR_SLIP
.L_wpool_wheel_hs_angle:
    .2byte 0x0300
.L_wpool_wheel_hs_rate:
    .2byte 0x01EB  /* 0x2E0 x 2/3 */
.L_wpool_wheel_rear_field:
    .2byte CAR_DRIVE_FORCE
    nop  /* align */
    .balign 4
.L_pool_wheel_hs_divisor:
    .4byte 0x00168000  /* 22.5 */
    .balign 4
