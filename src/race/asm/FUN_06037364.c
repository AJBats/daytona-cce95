/* FUN_06037364  0x06037364-0x0603740D  (generated naked asm shim) */

/* Ultimate, stick (from DaytonaDecompV2 patches/stick.s):
 * The 3D pad's stick (and the Mission Stick's) drives DUSA's d-pad handling.
 * Assembled into patches/stick.patch by tools/mkpatch.py.
 *
 * CCE gives each car a controller type at race setup (0603514C, car +0x16A):
 * 0 pad, 1 Arcade Racer wheel (SMPC ID 0x13), 2 any other analog (the 3D pad
 * in analog mode, 0x16, and the Mission Stick). Types 1 and 2 used CCE's
 * analog core step (0603631C) and front wheels set straight from the steer
 * (0604D780), neither of which our handling patches touch, so a 3D pad drove
 * mostly CCE's car; and type 2's steering (06037364) followed the stick at
 * once, a flick being full lock in one tick (the playtester's "way too
 * sensitive"). DUSA's analog path was written for the wheel (the 3D pad came
 * out a year later) and also follows at once.
 *
 * Now type 2 takes the pad's core step and front-wheel filter, the d-pad's
 * car through and through (patches/wheel.s routes both analog types there),
 * and its steering is Stick Lab's (stickviz/steer.h,
 * tried on the Saturn). The handling reads the steer through CCE 0604D580
 * (patches/steer_deadzone.patch): under 6 doesn't turn the car and past 80
 * turns it no further, the d-pad's target of 112 only setting how fast it
 * gets there. The 3D pad reaches its last value (X 0 or 255) with a third of
 * the stick's travel to go, so the stick's own range is all of it: past a dead
 * zone of 8 around 128 the target is 5 and 5/8 of the tilt, rounded up, 6 at
 * the first count and 80 at the last. Outward the steer takes the d-pad's own
 * steps (1/14, 1/10, 1/6 of the gap to 112 a tick for HANDLING SLOW, NORMAL,
 * QUICK) and stops at the stick's target, so a flick turns no faster than the
 * d-pad does and every target is reached; toward the centre it follows the
 * stick at once, as the d-pad drops to 0 when let go, and across the centre it
 * goes through 0 first, as the d-pad does when the other way is pressed. The
 * wheel (type 1) has DUSA's analog path: patches/wheel.s.
 *
 * The analog triggers stay CCE's (0603740E, 06037442): the pedal follows the
 * trigger, gas and brake both, into DUSA's pedal scaling.
 */

int FUN_06037364(void) asm {
        /* == Ultimate: stick == */
        mov.l @(8, r13), r1
        mov.b @r1, r1
        mov.l .L_pool_stick_mirror_at, r7
        mov.w .L_wpool_stick_car_slot, r5
        mov.b @(r0, r5), r5
        add r5, r7
        mov.b @r7, r7
        tst r7, r7
        bt stick_upright
        not r1, r1  /* not r1,r1 */
    stick_upright:
        extu.b r1, r1
        add #-128, r1  /* -128 .. 127 from the centre */
        mov r1, r6
        cmp/pz r1
        bt stick_tilt
        neg r1, r1
    stick_tilt:
        add #-8, r1  /* past the dead zone */
        cmp/pl r1
        bf/s stick_sized
        mov #0, r5
        mov r1, r5  /* 5 + ceil(5x / 8) = (5x + 47) / 8 */
        shll2 r5
        add r1, r5
        add #47, r5
        shlr2 r5
        shlr r5
    stick_sized:  /* r5: the target's size */
        mov.w .L_wpool_stick_steer_field, r3
        mov.l @(r0, r3), r4
        cmp/pz r6
        bt stick_same_side
        neg r4, r4
    stick_same_side:
        cmp/pz r4
        bt stick_outward
        mov #0, r4  /* across the centre: through 0 */
    stick_outward:
        cmp/gt r4, r5
        bf stick_follow  /* toward the centre: follow at once */
        mov.w .L_wpool_stick_handling_field, r2
        mov.b @(r0, r2), r2
        mova .L_wpool_stick_divisors, r0
        mov.b @(r0, r2), r0
        mov #112, r1
        sub r4, r1  /* the d-pad's gap to its target */
        sts.l pr, @-r15
        mov.l .L_pool_stick_divide_at, r3
        jsr @r3  /* r1 / r0 in r1, as the d-pad's ramp calls it (keeps r2-r7) */
        nop
        lds.l @r15+, pr
        add r1, r4
        mov r14, r0
        cmp/gt r5, r4
        bf stick_signed
    stick_follow:
        mov r5, r4  /* the stick's target */
    stick_signed:
        cmp/pz r6
        bt stick_store
        neg r4, r4
    stick_store:
        mov.w .L_wpool_stick_steer_field, r3
        rts
        mov.l r4, @(r0, r3)
    .L_pool_stick_mirror_at:
        .4byte 0x060527D8
    .L_pool_stick_divide_at:
        .4byte FUN_06048160
    .L_wpool_stick_car_slot:
        .2byte 0x0012
    .L_wpool_stick_steer_field:
        .2byte 0x0078
    .L_wpool_stick_handling_field:
        .2byte 0x01C9
        nop  /* align */
    .L_wpool_stick_divisors:
        .2byte 0x0E0A  /* SLOW 14, NORMAL 10 */
        .2byte 0x0600  /* QUICK 6 */
        nop
    .L_wpool_060373EE:
        .2byte 0x0000
    .L_pool_060373F0:
        .4byte 0x00000018
    .L_060373F4:
        sub r5, r4
        cmp/gt r1, r4
        bt .L_06037408
        mov r1, r4
        bra .L_06037408
        nop
    .L_06037400:
        add r5, r4
        cmp/gt r4, r1
        bt .L_06037408
        mov r1, r4
    .L_06037408:
        mov.l r4, @(r0, r3)
        rts
        nop
}
