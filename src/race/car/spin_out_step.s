/* spin_out_step: CCE's 06039DCC-06039ED7
 * Spin-out: starts one (72 ticks) from the event flags slide_step raises, turns the car on screen
 * by a table, and takes speed off each tick. */

/* Ultimate, spin_rates:
 * Spin-out and wheel rates, DUSA's at 30 Hz. Patch 30.
 *
 * Found by the per-tick audit of 2026-11-09 (docs/driving_model.md row 29);
 * each value is DUSA's converted by the rules there:
 * - Speed lost each tick of a spin-out (CCE 06039E16, DUSA 06008252):
 *   DUSA 227 per 20 Hz tick; CCE kept 0x25E x 0x4000 / 65536 = 151 per
 *   30 Hz tick, so a spin-out cost 50% more speed (18 km/h for DUSA's 12).
 *   Speed is in per-tick units (CCE's are 2/3 of DUSA's), so this is an
 *   acceleration: 227 x 4/9 = 101 = 0x25E x 0x2AAB / 65536.
 * - Front wheels back to the centre during a spin-out or a flip (CCE
 *   0604D804, DUSA 0602F144, the same routine): 0x71C per tick in both, so
 *   full lock to centre in 0.6 s instead of 0.9 s. x 2/3: 0x4BD.
 * - Wheel spin on screen (CCE 0604D708, DUSA 0602F41C): the step follows
 *   speed, already per tick, but its caps 0xAAA (and 0x2AAA while the rear
 *   spins, 0604D74C) were DUSA's per tick, so the wheels turned 1.5x as
 *   fast. x 2/3: 0x71C, 0x1C71.
 */

    .global spin_out_step
spin_out_step:
    mov.l r14, @-r15
    mov r4, r14
    mov.w .L_CAR_SPIN_OUT_06039EAA, r0
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_car_sound_06039EBC, r13
    mov.l @(r0, r14), r0
    tst r0, r0
    bt .L_06039E46
    mov.w .L_wpool_06039EAC, r0
    mov.w @(r0, r14), r5
    add #-0x2, r0
    mov.l @(r0, r14), r3
    neg r5, r5
    add #0x48, r5
    add #-0x1, r3
    mov.l r3, @(r0, r14)
    extu.w r5, r4
    shll r4
    mov r14, r0
    add #CAR_EVENTS, r0
    mov.b @r0, r0
    tst #0x40, r0
    bt .L_06039E02
    mov.l .L_tuning_turn_curve_1_06039EC0, r0
    bra .L_06039E04
    nop
.L_06039E02:
    mov.l .L_tuning_turn_curve_2_06039EC4, r0
.L_06039E04:
    mov.w @(r0, r4), r5
    mov.w .L_wpool_06039EAE, r0
    mov.b @(r0, r14), r0
    cmp/pz r0
    bt .L_06039E12
    bra .L_06039E16
    extu.w r5, r0
.L_06039E12:
    extu.w r5, r0
    neg r0, r0
.L_06039E16:
    mov.w .L_wpool_06039EB0, r5
    mov.w .L_wpool_06039EB2, r4
    mov.l .L_multiply_fixed_06039EC8, r2
    jsr @r2
    mov.w r0, @(26, r14)
    mov.l @(CAR_SPEED, r14), r3
    sub r0, r3
    mov.l r3, @(CAR_SPEED, r14)
    mov.w .L_CAR_SPIN_OUT_06039EAA, r0
    mov.l @(r0, r14), r0
    tst r0, r0
    bf .L_06039E94
    mov #0x4, r6
    mov.l @(CAR_EVENTS, r14), r2
    mov #0x1, r5
    mov.l .L_pool_06039ECC, r1
    and r1, r2
    mov.l r2, @(CAR_EVENTS, r14)
    jsr @r13
    mov r14, r4
    mov.w .L_wpool_06039EB4, r3
    mov.w .L_CAR_SOUND_TIMER_06039EB6, r0
    bra .L_06039E94
    mov.w r3, @(r0, r14)
.L_06039E46:
    mov #0x14, r1
    mov.l @(CAR_KMH, r14), r2
    cmp/hs r1, r2
    bf .L_06039E94
    mov.w .L_CAR_FLIP_06039EB8, r0
    mov.l @(r0, r14), r0
    tst r0, r0
    bf .L_06039E94
    mov r14, r0
    add #CAR_EVENTS, r0
    mov.b @r0, r0
    tst #0x10, r0
    bt/s .L_06039E78
    mov #0x48, r4
    mov #-0x1, r3
    mov.w .L_CAR_SPIN_OUT_06039EAA, r0
    mov #0x13, r6
    mov.l r4, @(r0, r14)
    mov #0x0, r5
    mov.w .L_wpool_06039EAE, r0
    mov.b r3, @(r0, r14)
    jsr @r13
    mov r14, r4
    bra .L_06039E94
    nop
.L_06039E78:
    mov r14, r0
    add #CAR_EVENTS, r0
    mov.b @r0, r0
    tst #0x20, r0
    bt .L_06039E94
    mov #0x1, r3
    mov.w .L_CAR_SPIN_OUT_06039EAA, r0
    mov #0x13, r6
    mov.l r4, @(r0, r14)
    mov #0x0, r5
    mov.w .L_wpool_06039EAE, r0
    mov.b r3, @(r0, r14)
    jsr @r13
    mov r14, r4
.L_06039E94:
    mov.l @(CAR_EVENTS, r14), r3
    mov.l .L_pool_06039ED0, r2
    mov.l .L_pool_06039ED4, r0
    and r2, r3
    mov r3, r1
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_SPIN_OUT_06039EAA:
    .2byte CAR_SPIN_OUT
.L_wpool_06039EAC:
    .2byte 0x00B2
.L_wpool_06039EAE:
    .2byte 0x01C1
.L_wpool_06039EB0:
    .2byte 0x025E
.L_wpool_06039EB2:
    /* == Ultimate: spin_rates == */
    .2byte 0x2AAB  /* spin-out speed loss multiplier, was 0x4000 */
.L_wpool_06039EB4:
    .2byte 0x0258
.L_CAR_SOUND_TIMER_06039EB6:
    .2byte CAR_SOUND_TIMER
.L_CAR_FLIP_06039EB8:
    .2byte CAR_FLIP
.L_wpool_06039EBA:
    .2byte 0xFFFF
    .balign 4
.L_car_sound_06039EBC:
    .4byte car_sound
.L_tuning_turn_curve_1_06039EC0:
    .4byte tuning_turn_curve_1
.L_tuning_turn_curve_2_06039EC4:
    .4byte tuning_turn_curve_2
.L_multiply_fixed_06039EC8:
    .4byte multiply_fixed
.L_pool_06039ECC:
    .4byte 0xBFFFFFFF
.L_pool_06039ED0:
    .4byte 0xEFFFFFFF
.L_pool_06039ED4:
    .4byte 0xDFFFFFFF
