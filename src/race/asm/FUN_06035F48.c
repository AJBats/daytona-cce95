/* FUN_06035F48  0x06035F48-0x0603631B  (generated naked asm shim) */

/* Ultimate, high_speed_grip_loss (from DaytonaDecompV2 patches/high_speed_grip_loss.s):
 * High-speed grip loss in the core handling step (CCE 06035F48 pad variant,
 * DUSA 0602D43C). Code: all cars. Assembled into
 * patches/high_speed_grip_loss.patch by tools/mkpatch.py.
 * DUSA, 20 Hz: if timer +0x166 <= 0, km/h >= 240, +0x40 != 0, grip +0x10C
 *   <= 0x6800 and |slip rate +0x154| > 0x2F8: n = clamp(excess, 4, 10);
 *   then each tick grip *= (10 - n)/10 while n counts down.
 * CCE rewrote it: km/h >= 100, rear grip limit <= per-car value +0x148, only
 *   when |slip angle +0x68| <= 0x300 (so never mid-slide), threshold 0x1B0,
 *   n up to 48, divisor 48.
 * Restored at 30 Hz: slip rate per tick x2/3, durations x3/2.
 * Per car: CCE's +0x148 scales DUSA's grip threshold, as DUSA's coders would
 * have made their 0x6800 a per-car number. Threshold = (+0x148 >> 16) x 13,
 * so the Hornet (0x8000000) keeps 0x6800; Phoenix (0x9000000) 0x7500, sooner;
 * the secret car and horse 2 (0x6000000) 0x4E00; Balance (0x1000000) 0x0D00,
 * almost never. Bigger snaps more easily in both games.
 * CCE also floored the countdown at 0 (06035FE2); DUSA doesn't, so when the
 * -3 step (+0xC4 = 0, DUSA +0x11C) passes 0 its last tick multiplies grip
 * by (10 + 1)/10 or (10 + 2)/10. With the floor gone the same tick here is
 * (15 + 1)/15 or (15 + 2)/15, 1.067 and 1.133 (DUSA's to the power 2/3:
 * 1.066, 1.129). Checked with n = 2 and +0xC4 = 0 poked in: n -> -1, grip
 * 65536 -> 69905; with the floor n -> 0 and grip unchanged.
 */

/* Ultimate, rotation_clamp (from DaytonaDecompV2 patches/rotation_clamp.s):
 * Core step rear rotation clamp (CCE 06036100, DUSA 0602D5DC), at 30 Hz.
 * Assembled into patches/rotation_clamp.patch by tools/mkpatch.py.
 *
 * The slide rate is set to (front term) - r11 per tick, where r11 = -r6 and
 * r6 = 3 x the rear rotation term, clamped so it never exceeds the slip angle
 * (+0x68 CCE, +0x5C DUSA): one tick can rotate the car at most back to
 * straight. The rotation term is per tick (patch 8 scales it by 2/3), but the
 * clamp is an angle that CCE left unscaled, so whenever the clamp applies CCE
 * rotates 1.5x DUSA's amount per unit time. At 30 Hz the per-tick limit is
 * 2/3 of the slip angle.
 * Evidence (forced DUSA state, early-upshift peel-out, rel 192-198 and
 * 246-252): unclamped ticks match DUSA (CCE r11 x 1.5 = -486 vs -486,
 * -976 vs -975), clamped ticks are 1.5x (-1042 vs -738, -1371 vs -931).
 *
 * The scaled limit rounds away from zero, so a residual slip of a unit or
 * two still straightens out (rounding it to 0 left the car with a
 * permanent tiny slip on straights).
 * The block at 06036100 calls the cave and returns r6; its old tail
 * (06036124-0603612E) becomes unreachable. r7, written only on one clamp
 * path, is dead (next written at 060361F2 before any read).
 *
 * Cave: the unreferenced function at 0603C304, after the camera routine.
 */

/* Ultimate, slide_rate (from DaytonaDecompV2 patches/slide_rate.patch):
 * Slide-rate clamp in the core handling step (CCE 06035F48, DUSA 0602D43C).
 * DUSA, 20 Hz: rate(+0x178) = clamp(target, +-768); slip(+0x5C) += rate * 7/8.
 * CCE clamps at +-256 (a /3 rescale), halving how fast a slide can build in
 * real time. The 30 Hz equivalent of 768 per tick is 512.
 */

/* Ultimate, slip_limit (from DaytonaDecompV2 patches/slip_limit.patch):
 * Slip angle limits back to DUSA's (CCE core step end 060362A4, DUSA
 * 0602D76A). Above 65 km/h a slip angle of at least the spin-out limit sets
 * the spin-out flags in +0x30 (DUSA +0x00); then the slip is clamped. Angles,
 * so no tick-rate conversion. CCE raised both:
 *   spin-out limit  DUSA 0x3280, CCE 0x3400
 *   clamp           DUSA 0x3400, CCE 0x3600
 * Evidence (steady full-lock donut, DUSA state forced every tick): DUSA's
 * slip sits on -0x3400 every tick, CCE's runs on to -13600..-13760 and its
 * heading step comes out 15-20% larger, a tighter, faster-spinning donut.
 */

int FUN_06035F48(void) asm {
        sts.l pr, @-r15
        mov r14, r0
        mov.w .L_wpool_06035FA8, r1
        mov.l @(r0, r1), r10
        mov.w .L_wpool_06035FAA, r11
        mov.w .L_wpool_06035FAC, r2
        mov.w @(r0, r2), r7
        /* == Ultimate: wheel == */
        /* High-speed grip loss: the wheel's in the cave, the pad's in place. */
        bra wheel_hs_select
        cmp/pl r7
    DAT_06035F5A:
        mov.w .L_wpool_06035FAE, r3
        mov.l .L_pool_06035FBC, r5
        neg r3, r4
        neg r5, r6
        mov.l @(52, r0), r7
        mov.w .L_wpool_06035FB0, r8
        cmp/gt r7, r8
        bt .L_06035FD0
        mov.w .L_wpool_06035FB2, r2
        mov.w @(r0, r2), r9
        tst r9, r9
        bt .L_06035FD0
        /* == Ultimate: high_speed_grip_loss == */
        mov.l @(328, gbr), r0  /* +0x148 (was: load the rear grip limit for CCE's check) */
        shlr16 r0
        mov #13, r2
        mulu.w r2, r0
        mov r14, r0
        sts macl, r5  /* grip threshold */
        neg r5, r6
        mov.w .L_wpool_06035FB6, r2
        mov.l @(r0, r2), r9
        cmp/gt r5, r9
        bt .L_06035FD0
        cmp/gt r9, r6
        bt .L_06035FD0
        mov r10, r8
        cmp/gt r3, r10
        bt .L_06035F98
        cmp/ge r4, r10
        bt .L_06035FD0
        neg r8, r8
    .L_06035F98:
        sub r3, r8
        /* == Ultimate: high_speed_grip_loss == */
        mov #6, r1  /* n >= 6 ticks */
        /* == Ultimate: high_speed_grip_loss == */
        mov #15, r2  /* n <= 15 ticks */
        cmp/gt r1, r8
        bt .L_06035FC0
        mov r1, r8
        bra .L_06035FC6
        nop
    .L_wpool_06035FA8:
        .2byte 0x0044
    .L_wpool_06035FAA:
        .2byte 0x018E
    .L_wpool_06035FAC:
        .2byte 0x0176
    .L_wpool_06035FAE:
        /* == Ultimate: high_speed_grip_loss == */
        .2byte 0x01FB  /* slip-rate threshold 0x2F8 x 2/3 */
    .L_wpool_06035FB0:
        /* == Ultimate: high_speed_grip_loss == */
        .2byte 0x00F0  /* speed >= 240 km/h */
    .L_wpool_06035FB2:
        .2byte 0x0014
    .L_wpool_06035FB4:
        .2byte 0x00F8
    .L_wpool_06035FB6:
        /* == Ultimate: high_speed_grip_loss == */
        .2byte 0x0070  /* check grip +0x70 instead of the slip angle */
    .L_pool_06035FB8:
        .4byte 0xFFFF0000
    .L_pool_06035FBC:
        /* == Ultimate: high_speed_grip_loss == */
        .4byte 0x00006800  /* the Hornet's threshold, replaced per car above */
    .L_06035FC0:
        cmp/gt r8, r2
        bt .L_06035FC6
        mov r2, r8
    .L_06035FC6:
        mov.l @(48, r0), r1
        mov.l .L_pool_06036088, r3
        or r3, r1
        mov.l r1, @(48, r0)
        mov.w r8, @(r0, r11)
    .L_06035FD0:
        mov.w @(r0, r11), r3
        cmp/pl r3
        bf .L_06036026
        mov.w .L_wpool_0603607A, r1
        mov.l @(r0, r1), r4
        tst r4, r4
        bf .L_06035FE0
        add #-0x2, r3
    .L_06035FE0:
        add #-0x1, r3
        /* == Ultimate: high_speed_grip_loss == */
        nop  /* was: cmp/pz r3, bt, mov #0,r3 (CCE's floor) */
        nop
        nop
    .L_06035FE8:
        mov.l @(48, r0), r2
        mov.l .L_pool_06036088, r4
        or r4, r2
        mov.l r2, @(48, r0)
        mov.w r3, @(r0, r11)
        mov.l .L_pool_0603608C, r4
    DAT_06035FF4:
        mov r4, r2
        mov #0x0, r5
        shll16 r3
        sub r3, r2
        mov r2, r3
        cmp/pz r2
        bf .L_06036020
        mov.w .L_wpool_0603607C, r1
        mov.l @(r0, r1), r5
        dmuls.l r3, r5
        sts mach, r3
        sts macl, r5
        xtrct r3, r5
        mov.w .L_wpool_0603607E, r2
        mov r5, r3
        mov.l r4, @(0, r2)
        shlr16 r3
        exts.w r3, r3
        mov.l r3, @(16, r2)
        shll16 r5
        mov.l r5, @(20, r2)
        mov.l @(28, r2), r5
    .L_06036020:
        mov.w .L_wpool_0603607C, r1
        bsr FUN_06035C58
        mov.l r5, @(r0, r1)
    .L_06036026:
        mov.w .L_wpool_06036080, r1
        mov.l @(r0, r1), r4
        mov.l .L_pool_06036090, r0
        jsr @r0
        nop
        shll16 r10
        dmuls.l r0, r10
        sts mach, r0
        sts macl, r10
        xtrct r0, r10
        shlr16 r10
        exts.w r10, r10
        neg r10, r10
        mov r14, r0
        mov.w .L_wpool_06036082, r1
        mov.w .L_wpool_0603607C, r2
        mov.l @(r0, r1), r3
        mov.l @(r0, r2), r4
        dmuls.l r3, r4
        sts mach, r3
        sts macl, r4
        xtrct r3, r4
        mov.w .L_wpool_06036084, r2
        mov.w @(r0, r2), r3
        dmuls.l r3, r4
        sts mach, r3
        sts macl, r4
        shll8 r3
        shlr16 r4
        shlr8 r4
        or r3, r4
        mov.l @(36, r0), r2
        mov.l .L_pool_06036094, r3
        cmp/ge r3, r2
        bt .L_0603609C
        mov #0x0, r3
        mov.l .L_pool_06036098, r6
        cmp/ge r3, r4
        bt .L_06036076
        neg r6, r6
    .L_06036076:
        bra .L_060360B4
        mov.l r3, @-r15
    .L_wpool_0603607A:
        .2byte 0x00C4
    .L_wpool_0603607C:
        .2byte 0x0070
    .L_wpool_0603607E:
        .2byte 0xFF00
    .L_wpool_06036080:
        .2byte 0x0068
    .L_wpool_06036082:
        .2byte 0x00F8
    .L_wpool_06036084:
        .2byte 0x016E
    .L_wpool_06036086:
        .2byte 0x0000
    .L_pool_06036088:
        .4byte 0x00000002
    .L_pool_0603608C:
        /* == Ultimate: high_speed_grip_loss == */
        .4byte 0x000F0000  /* grip *= (15 - n)/15 */
    .L_pool_06036090:
        .4byte FUN_06047D3C
    .L_pool_06036094:
        .4byte 0x00000100
    .L_pool_06036098:
        .4byte 0x00004000
    .L_0603609C:
        mov r2, r3
        dmuls.l r2, r3
        sts mach, r2
        sts macl, r3
        xtrct r2, r3
        mov.l r3, @-r15
        mov r4, r5
        mov r3, r4
        mov.l .L_pool_0603611C, r0
        jsr @r0
        nop
        mov r0, r6
    .L_060360B4:
        mov r14, r0
        mov.w .L_wpool_06036114, r1
        mov #0x0, r8
        mov.w @(r0, r1), r2
        cmp/pl r2
        bf .L_060360FA
        mov.l @(52, r0), r2
        mov #0x46, r4
        cmp/ge r4, r2
        bt .L_060360FA
        mov.w .L_wpool_06036116, r1
        mov.w @(r0, r1), r2
        mov.w .L_wpool_06036118, r3
        mov.l @(r0, r3), r4
        xor r2, r4
        cmp/pz r4
        bt .L_060360FA
        mov #0x1, r8
        shar r2
        mov #0x9, r5
        muls.w r2, r5
        shll16 r6
        sts macl, r4
        mov.l .L_pool_06036120, r0
        jsr @r0
        nop
        dmuls.l r0, r6
        sts mach, r2
        sts macl, r6
        xtrct r2, r6
        shlr16 r6
        exts.w r6, r6
        cmp/pz r6
        bt .L_060360FA
        mov #0x0, r6
    .L_060360FA:
        mov.w .L_wpool_06036118, r3
        mov r14, r0
        mov.l @(r0, r3), r5
        /* == Ultimate: rotation_clamp == */
        mov.l .L_pool_rotation_clamp_clamp_at, r1
        jsr @r1
        nop
        bra .L_06036130
        nop
        nop
    .L_pool_rotation_clamp_clamp_at:
        .4byte rotation_clamp_clamp
        bra .L_06036130
        nop
    .L_wpool_06036114:
        .2byte 0x0176
    .L_wpool_06036116:
        .2byte 0x0014
    .L_wpool_06036118:
        .2byte 0x0068
    .L_wpool_0603611A:
        .2byte 0x0000
    .L_pool_0603611C:
        /* == Ultimate: rotation_atan == */
        /* Call sites: the two atan2 calls and the yaw divide call get the routines. */
        .4byte rotation_atan_atan_rear
    .L_pool_06036120:
        .4byte FUN_06047D3C
    .L_06036124:
        neg r6, r6
        cmp/gt r6, r5
        bt .L_0603612E
        bra .L_06036130
        mov #0x0, r7
    .L_0603612E:
        mov r5, r6
    .L_06036130:
        neg r6, r11
        mov r14, r0
        mov.w .L_wpool_06036154, r1
        mov.l @(r0, r1), r5
        sub r11, r10
        sub r5, r10
        mov.w .L_wpool_06036156, r3
        mov.b @(r0, r3), r2
        tst r2, r2
        bt .L_0603617C
        add r10, r5
        mov.w .L_wpool_06036158, r3
        neg r3, r4
        cmp/gt r4, r5
        bt .L_0603615A
        mov r4, r5
        bra .L_06036160
        nop
    .L_wpool_06036154:
        .2byte 0x0104
    .L_wpool_06036156:
        .2byte 0x01CB
    .L_wpool_06036158:
        /* == Ultimate: slide_rate == */
        .2byte 0x0200  /* clamp, +0x1CB set path */
    .L_0603615A:
        cmp/gt r5, r3
        bt .L_06036160
        mov r3, r5
    .L_06036160:
        mov.l r5, @(r0, r1)
        mov.w .L_wpool_0603617A, r2
        mov.l @(r0, r2), r3
        mov r3, r6
        add r3, r5
        sub r5, r6
        neg r6, r6
        shar r6
        shar r6
        shar r6
        sub r6, r5
        bra .L_060361A2
        nop
    .L_wpool_0603617A:
        .2byte 0x0068
    .L_0603617C:
        /* == Ultimate: car_traits == */
        bra car_traits_lag
        nop
    DAT_06036180:
        add r10, r5
        mov.w .L_wpool_06036190, r3
        neg r3, r4
        cmp/gt r4, r5
        bt .L_06036192
        mov r4, r5
        bra .L_06036198
        nop
    .L_wpool_06036190:
        /* == Ultimate: slide_rate == */
        .2byte 0x0200  /* clamp, +0x1CB clear path */
    .L_06036192:
        cmp/gt r5, r3
        bt .L_06036198
        mov r3, r5
    .L_06036198:
        mov.l r5, @(r0, r1)
        mov.w .L_wpool_060361D2, r2
        mov.l @(r0, r2), r3
        mov r3, r6
        add r3, r5
    .L_060361A2:
        mov.l r5, @(r0, r2)
        mov.w .L_wpool_060361D4, r1
        mov.w .L_wpool_060361D6, r2
        mov.l @(r0, r1), r3
        mov.l @(r0, r2), r4
        dmuls.l r3, r4
        sts mach, r3
        sts macl, r4
        xtrct r3, r4
        mov.w .L_wpool_060361D8, r2
        mov.w @(r0, r2), r3
        dmuls.l r3, r4
        sts mach, r3
        sts macl, r4
        shll8 r3
        shlr16 r4
        shlr8 r4
        or r3, r4
        mov.l @r15+, r3
        tst r3, r3
        bf .L_060361E0
        mov.l .L_pool_060361DC, r6
        bra .L_060361EC
        nop
    .L_wpool_060361D2:
        .2byte 0x0068
    .L_wpool_060361D4:
        .2byte 0x00F4
    .L_wpool_060361D6:
        .2byte 0x006C
    .L_wpool_060361D8:
        .2byte 0x016C
    .L_wpool_060361DA:
        .2byte 0x0000
    .L_pool_060361DC:
        .4byte 0x00004000
    .L_060361E0:
        mov r4, r5
        mov r3, r4
        mov.l .L_pool_06036200, r0
        jsr @r0
        nop
        mov r0, r6
    .L_060361EC:
        mov r14, r0
        mov #0x32, r3
        mov.w .L_wpool_060361FE, r4
        mov.l @(52, r0), r7
        cmp/gt r3, r7
        bt .L_06036204
        mov r3, r7
        bra .L_0603620A
        nop
    .L_wpool_060361FE:
        .2byte 0x00FA
    .L_pool_06036200:
        /* == Ultimate: rotation_atan == */
        .4byte rotation_atan_atan_front
    .L_06036204:
        cmp/gt r7, r4
        bt .L_0603620A
        mov r4, r7
    .L_0603620A:
        sub r3, r4
        sub r3, r7
        shll8 r7
        mov r4, r0
        mov.l .L_pool_0603627C, r12
        jsr @r12
        mov r7, r1
        mov r14, r0
        /* == Ultimate: rotation_atan == */
        /* Front term scaling: DUSA (r * k) >> 8; CCE shifted >> 7 (seven shar, */
        /* interleaved with other code) to make up for its smaller gain. k runs from */
        /* 2 to 5 (pad, 0602D6E0) or 2 to 6 (DUSA's analog core 0602D328, the */
        /* Arcade Racer wheel's) between 50 and 250 km/h: k = 0x200 + slope x r1, */
        /* slope 3 or 4 (CCE kept 3 for both cores). DUSA's analog core shifts with */
        /* shar, its pad core with shlr8, the same while r * k >= 0, and it is: r is */
        /* the front atan of a positive grip product and k is at least 2. The */
        /* block is rebuilt with the slope from the car's steering (steer_model, */
        /* patches/steering_choice.s, from the car in GBR); the literal loads of */
        /* 0x14 and 0x68 become immediates. */
        bsr steering_choice_steer_model  /* steer_model: T for the wheel's steering */
        mov #3, r4
        movt r3
        add r3, r4  /* slope 4 for the wheel's steering, else 3 */
        muls.w r4, r1
        mov #2, r3
        shll8 r3
        sts macl, r7
        add r3, r7  /* k = 0x200 + slope x r1 */
        mov r14, r0
        mov #20, r1  /* 0x14 */
        mov #104, r2  /* 0x68 */
        mov.w @(r0, r1), r3
        mov.l @(r0, r2), r4
        mov r4, r13
        mov r3, r5
        sub r4, r5
        mov.l r7, @-r15
        muls.w r6, r7
        sts macl, r6
        neg r4, r4
        shlr8 r6
        mov r5, r7
        xor r3, r7
        nop
        nop
        cmp/pz r7
        bt .L_0603626C
        mov.l .L_pool_06036280, r4
        cmp/pz r3
        bt .L_0603625A
        neg r4, r4
    .L_0603625A:
        sub r4, r3
        neg r3, r3
        dmuls.l r3, r6
        mov r4, r0
        mov.l .L_pool_0603627C, r12
        jsr @r12
        sts macl, r1
        mov r0, r6
        mov r14, r0
    .L_0603626C:
        cmp/pz r5
        bf .L_06036284
        cmp/gt r5, r6
        bt .L_0603628E
        bra .L_06036290
        nop
    .L_wpool_06036278:
        .2byte 0x0014
    .L_wpool_0603627A:
        .2byte 0x0068
    .L_pool_0603627C:
        .4byte FUN_06048160
    .L_pool_06036280:
        .4byte 0x00000FE0
    .L_06036284:
        neg r6, r6
        cmp/gt r6, r5
        bt .L_0603628E
        bra .L_06036290
        nop
    .L_0603628E:
        mov r5, r6
    .L_06036290:
        shll8 r6
        mov.l @r15+, r0
        mov.l .L_pool_060362D0, r12
        jsr @r12
        mov r6, r1
        mov r0, r6
        mov r14, r0
        sub r5, r6
        mov.w .L_wpool_060362CA, r1
        mov.l r6, @(r0, r1)
        mov.l @(52, r0), r3
        mov.w .L_wpool_060362CC, r4
        cmp/ge r3, r4
        mov.w .L_wpool_060362CE, r7
        bt .L_060362F8
        mov.l @(r0, r7), r6
        mov.l .L_pool_060362D4, r5
        cmp/ge r6, r5
        bt .L_060362E0
        neg r5, r5
        cmp/gt r6, r5
        bt .L_060362F8
        mov.l @(48, r0), r2
        mov.l .L_pool_060362D8, r3
        or r3, r2
        mov.l .L_pool_060362DC, r3
        or r3, r2
        bra .L_060362F8
        mov.l r2, @(48, r0)
    .L_wpool_060362CA:
        .2byte 0x0064
    .L_wpool_060362CC:
        .2byte 0x0041
    .L_wpool_060362CE:
        .2byte 0x0068
    .L_pool_060362D0:
        /* == Ultimate: rotation_atan == */
        .4byte rotation_atan_yaw_div
    .L_pool_060362D4:
        /* == Ultimate: slip_limit == */
        .4byte 0xFFFFCD80  /* spin-out limit */
    .L_pool_060362D8:
        .4byte 0x20000000
    .L_pool_060362DC:
        .4byte 0x40000000
    .L_060362E0:
        mov.l @(48, r0), r2
        mov.l .L_pool_060362F0, r3
        or r3, r2
        mov.l .L_pool_060362F4, r3
        or r3, r2
        bra .L_060362F8
        mov.l r2, @(48, r0)
    .L_wpool_060362EE:
        .2byte 0x0000
    .L_pool_060362F0:
        .4byte 0x10000000
    .L_pool_060362F4:
        .4byte 0x40000000
    .L_060362F8:
        mov.l @(r0, r7), r6
        mov.l .L_pool_06036318, r3
        cmp/ge r6, r3
        bt .L_06036306
        neg r3, r3
        cmp/ge r6, r3
        bt .L_0603630E
    .L_06036306:
        mov r3, r6
        mov #0x1, r4
        mov.w .L_wpool_06036314, r1
        mov.w r4, @(r0, r1)
    .L_0603630E:
        lds.l @r15+, pr
        rts
        mov.l r6, @(r0, r7)
    .L_wpool_06036314:
        .2byte 0x017E
    .L_wpool_06036316:
        .2byte 0x0000
    .L_pool_06036318:
        /* == Ultimate: slip_limit == */
        .4byte 0xFFFFCC00  /* clamp */
}
