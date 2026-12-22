/* FUN_06032918  0x06032918-0x06032AAF  (generated naked asm shim) */

/* Ultimate, rotation_atan (from DaytonaDecompV2 patches/rotation_atan.s):
 * Core step rotation terms (CCE 06035F48, DUSA 0602D43C), computed DUSA's way.
 * Assembled into patches/rotation_atan.patch by tools/sh2asm.py.
 *
 * The core step computes atan(grip_limit * grip * gain / v^2) twice:
 *   rear  (gripR, gain +0x16E) -> a per-tick rotation limit on the slide rate
 *   front (gripF, gain +0x16C) -> an angle that sets the yaw field +0x64
 * CCE calls atan2(den = v^2, num) at 060360AC (rear) and 060361E4 (front).
 *
 * DUSA's atan (06027378, table TABLE.BIN at 002F0000, 1/256 steps):
 *   q = |n| / den (16.16); index = (q + 128) >> 8 (rounded); r = table[index];
 *   q >= 1 takes DUSA's piecewise atan; negate for n < 0; r == 0 -> a per-car
 *   minimum (+0x7F rear, +0x7E front).
 * CCE truncates to 1/512 steps and has no minimum.
 *
 * Units: CCE's gain is DUSA's x 8/27 (patch 7) and v^2 is x 4/9, so
 * n = num x 3/2 over CCE's den gives DUSA's q exactly. CCE's atan table holds
 * DUSA's at every even entry (identical values): table[2 * index]. For
 * q >= 1, CCE's atan2 (finer than DUSA's piecewise).
 * Minimums: DUSA Hornet +0x7F = 5, +0x7E = 7 (table 0602EE90), every car.
 * The rear result is a per-tick rotation: x 2/3 (rounded) at 30 Hz. The
 * front result is an angle: unchanged.
 *
 * The front angle then becomes yaw: DUSA yaw = t - (t - yaw) / 8 per tick
 * (t: the new target), which CCE dropped (yaw = t). A filter like this has
 * no exact 30 Hz twin: keeping (1/8)^(2/3) = 1/4 per tick matches its decay,
 * keeping 3/17 matches its lag behind a moving target (k/(1-k) ticks:
 * 1/7 x 50 ms = 3/14 x 33 ms). Yaw moves steadily through a slide, and the
 * forced test favours lag: heading step error 132 -> 107, travel 166 -> 150. CCE has no room for it
 * in place, so yaw_div replaces the divide helper call at 06036294 that
 * produces t + (front - slip) and folds the smoothing into its result.
 *
 * Cave: 06032918, a 408-byte function with no caller: no branch to it in
 * RACE.BIN, no pointer to it in any file on the disc, never executed.
 */

/* Ultimate, steer_hold (from DaytonaDecompV2 patches/steer_hold.s):
 * Input timing as DUSA has it (CCE input step 06036CEC: throttle, brake,
 * steering functions). Assembled into patches/steer_hold.patch by
 * tools/mkpatch.py.
 *
 * DUSA's 20 Hz car tick treats a button as pressed if it was down in any
 * frame since its previous tick: a 12-frame tap steers for 12, 15 or 15
 * frames depending on tick phase (14 on average), and its brake pedal
 * starts to release ~2 frames later than CCE's. CCE samples the pad once per
 * 30 Hz tick. Here the input step sees the pad word OR'ed with the word from
 * the previous tick, which gives the same +2 frames on average.
 *
 * Called in place of the throttle function, the first of the three (r1 = pad
 * word, r0 = car, r13 = key config); jumps on to it with the OR'ed word in
 * r1, which the throttle and brake functions only read, so the steering
 * function gets it too. The previous word is kept per key-config struct, in
 * two slots, one per player in 2-player play (the input step runs once a
 * tick for each player's car, and only for players' cars).
 *
 * Cave: in the dead function at 06032918, after the wheel filter; the slots
 * in the gap left at the end of the unreferenced 0603C304 function.
 */

/* Ultimate, throttle (from DaytonaDecompV2 patches/throttle.s):
 * Throttle input, DUSA's at 30 Hz (CCE 06036FDE; DUSA 0602FE6E/0602FEAC).
 * Assembled into patches/throttle.patch by tools/mkpatch.py.
 *
 * Raw throttle (CCE +0x88, DUSA +0x74) rests at 56; pedal = (raw - 56) x
 * 255 / 128 in both, full at raw 184.
 *   pressed:  DUSA +10 per 20 Hz tick, and once raw reaches 160 it jumps to
 *             184 (full); CCE +6 per 30 Hz tick, no jump.
 *   released: both: while raw > 176, -1 per tick; below, raw -= raw/16;
 *             under 111 it drops to 56. Per tick, so CCE ran both phases
 *             1.5x faster (on the back straight its engine drive fell from
 *             frame 16, DUSA's from frame 28, and its rear locked earlier
 *             under braking).
 * 30 Hz: +7 per tick (6.67) with DUSA's jump; the slow phase steps -1 on two
 * ticks out of three; the fast phase removes raw/24 per tick
 * ((15/16)^(2/3) = 0.958 kept).
 * Replaces the function: r0 = car, r1 = pad word, r13 = key config; sets
 * +0x84 (pressed flag) like the original. (The original also left +0x17C in
 * r9; no caller reads it: the input step saves and restores r9.)
 *
 * Cave: the dead function at 06032918, after the steering hold.
 */

/* Ultimate, wheel_filter (from DaytonaDecompV2 patches/wheel_filter.s):
 * Front wheel angle filter, pad (CCE 0604D780, DUSA 0602F0E8), converted to 30 Hz.
 * Assembled into patches/wheel_filter.patch by tools/sh2asm.py.
 *
 * DUSA, 20 Hz: wheel = (steer << 8 + wheel) / 2, half the gap left per tick.
 * CCE kept the halving at 30 Hz, so its wheel follows the steering faster.
 * 30 Hz: (1/2)^(2/3) = 0.630 of the gap left, so wheel += (t - wheel) x 0.370.
 * CCE has no room for the multiply in place; its pad path now calls this
 * (r0 = car; keeps r0).
 *
 * Cave: after the rotation routines in the dead function at 06032918.
 */

int FUN_06032918(void) asm {
        /* == Ultimate: rotation_atan == */
    rotation_atan_atan_rear:  /* call site 060360AC: r4 = den, r5 = num */
        sts.l pr, @-r15
        bsr rotation_atan_dusa_atan
        mov #5, r7
        mov.w .L_wpool_rotation_atan_k2_3, r1
        muls.w r0, r1
        sts macl, r0
        add r0, r0  /* r x 43692 = r x 2/3 x 65536 */
        mov.l .L_pool_rotation_atan_half, r1
        add r1, r0
        swap.w r0, r0
        exts.w r0, r0  /* round(r x 2/3) */
        lds.l @r15+, pr
        rts
        nop
    rotation_atan_atan_front:  /* call site 060361E4: r4 = den, r5 = num */
        sts.l pr, @-r15
        bsr rotation_atan_dusa_atan
        mov #7, r7
        lds.l @r15+, pr
        rts
        nop
    rotation_atan_yaw_div:  /* call site 06036294: r0 = r1 / r0, then yaw smoothing */
        sts.l pr, @-r15  /* caller: yaw = r0 - r5 (r5 = front - slip) */
        mov.l .L_pool_rotation_atan_divide, r2
        jsr @r2
        nop
        mov r0, r3
        sub r5, r3  /* t = new yaw target */
        mov.w .L_wpool_rotation_atan_yaw, r1
        mov r14, r2
        add r1, r2
        mov.l @r2, r2  /* old yaw */
        sub r2, r3
        mov.l .L_pool_rotation_atan_yaw_keep, r1
        dmuls.l r1, r3
        sts mach, r1
        sts macl, r3
        xtrct r1, r3  /* (t - old) x keep */
        sub r3, r0  /* caller stores t - (t - old) x keep */
        lds.l @r15+, pr
        rts
        nop
    rotation_atan_dusa_atan:  /* r4 = den (>= 1), r5 = num, r7 = minimum; returns r0 */
        sts.l pr, @-r15
        mov r5, r0
        shar r0
        add r0, r5  /* n = num x 3/2 */
        cmp/pz r5
        movt r6  /* r6 = 1 when n >= 0 */
        bt rotation_atan_pos
        neg r5, r5
    rotation_atan_pos:
        mov #-1, r2
        shll8 r2  /* r2 = FFFFFF00, divider */
        mov.l r4, @(0, r2)  /* DVSR = den */
        mov r5, r1
        shlr16 r1
        mov.l r1, @(16, r2)  /* DVDNTH */
        mov r5, r3
        shll16 r3
        mov.l r3, @(20, r2)  /* DVDNTL, starts the divide */
        mov.l @(28, r2), r0  /* q = |n| / den, 16.16 */
        add #64, r0
        add #64, r0  /* q + 128: round to DUSA's 1/256 step */
        mov #1, r1
        shll16 r1
        cmp/hi r0, r1
        bf rotation_atan_big  /* q >= 1 */
        shlr8 r0  /* DUSA index */
        shll2 r0  /* CCE entry 2 x index, 2 bytes each */
        mov.l .L_pool_rotation_atan_table, r1
        add r1, r0
        bra rotation_atan_have
        mov.w @r0, r0
    rotation_atan_big:
        mov.l .L_pool_rotation_atan_atan2, r0
        jsr @r0  /* atan2(den, |n|); leaves r6, r7 */
        nop
    rotation_atan_have:
        tst r0, r0
        bf rotation_atan_sign
        bra rotation_atan_done
        mov r7, r0  /* DUSA minimum */
    rotation_atan_sign:
        tst r6, r6
        bf rotation_atan_done
        neg r0, r0
    rotation_atan_done:
        lds.l @r15+, pr
        rts
        nop
    .L_wpool_rotation_atan_k2_3:
        .2byte 0x5556
    .L_wpool_rotation_atan_yaw:
        .2byte 0x0064
        nop  /* align */
    .L_pool_rotation_atan_table:
        .4byte DAT_0604C33C
    .L_pool_rotation_atan_atan2:
        .4byte FUN_06047E0C
    .L_pool_rotation_atan_half:
        .4byte 0x00008000
    .L_pool_rotation_atan_divide:
        .4byte FUN_06048160
    .L_pool_rotation_atan_yaw_keep:
        .4byte 0x00002D2D  /* 3/17, x 65536 */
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
        .2byte 0x007C
    .L_wpool_wheel_filter_wheel:
        .2byte 0x00AC
    .L_pool_wheel_filter_k:
        .4byte 0x00005EBB  /* 1 - 0.5^(2/3) = 0.370040, x 65536 */
        /* == Ultimate: steer_hold == */
    steer_hold_steer_hold:
        mov.l .L_pool_steer_hold_slots_at, r2  /* slot: key config (long), previous pad word (long) */
        mov.l @r2, r3
        cmp/eq r13, r3
        bt steer_hold_have
        tst r3, r3
        bt steer_hold_claim  /* slot 0 free */
        add #8, r2  /* slot 1 */
        mov.l @r2, r3
        cmp/eq r13, r3
        bt steer_hold_have
    steer_hold_claim:
        mov.l r13, @r2  /* a new controller: no previous word */
        mov #0, r3
        mov.l r3, @(4, r2)
    steer_hold_have:
        mov.l @(4, r2), r3  /* pad word at the previous tick */
        extu.w r1, r4
        mov.l r4, @(4, r2)
        or r3, r1
        mov.l .L_pool_steer_hold_steer, r12
        jmp @r12
        nop
    .L_pool_steer_hold_slots_at:
        .4byte .L_pool_steer_hold_slots
    .L_pool_steer_hold_steer:
        .4byte throttle_throttle  /* throttle routine (patches/throttle.s) */
        shar r4
        add #0x1, r12
        /* == Ultimate: throttle == */
    throttle_throttle:
        mov #1, r5
        mov #24, r2  /* key config: throttle mask at +0x18 */
        add r13, r2
        mov.w @r2, r2
        tst r1, r2
        bt throttle_release
        mov.w .L_wpool_throttle_flag_field, r2
        mov.l r5, @(r0, r2)  /* pressed */
        add #4, r2  /* +0x88 raw */
        mov.l @(r0, r2), r4
        mov.w .L_wpool_throttle_full, r8
        cmp/gt r8, r4
        bt throttle_store
        add #7, r4
        mov.w .L_wpool_throttle_jump_at, r3
        cmp/gt r4, r3
        bt throttle_store
        mov r8, r4  /* reached 160: full */
    throttle_store:
        rts
        mov.l r4, @(r0, r2)
    throttle_release:
        mov.w .L_wpool_throttle_raw_field, r3
        mov.l @(r0, r3), r4
        mov.w .L_wpool_throttle_slow_above, r2
        cmp/gt r4, r2
        bt throttle_fast
        mov.l .L_pool_throttle_phase_at, r6  /* slow phase: -1 on two ticks of three */
        mov.b @r6, r7
        add #1, r7
        mov #3, r2
        cmp/ge r2, r7
        bf throttle_count
        mov #0, r7
    throttle_count:
        mov.b r7, @r6
        tst r7, r7
        bt throttle_done
        bra throttle_done
        add #-1, r4
    throttle_fast:
        mov.w .L_wpool_throttle_k24, r2
        muls.w r4, r2
        sts macl, r6
        shlr16 r6  /* raw / 24 */
        sub r6, r4
        mov #111, r6
        cmp/ge r6, r4
        bt throttle_done
        mov #56, r4
    throttle_done:
        mov.l r4, @(r0, r3)
        mov #0, r7
        mov.w .L_wpool_throttle_flag_field, r2
        rts
        mov.l r7, @(r0, r2)  /* released */
    .L_wpool_throttle_flag_field:
        .2byte 0x0084
    .L_wpool_throttle_raw_field:
        .2byte 0x0088
    .L_wpool_throttle_full:
        .2byte 0x00B8
    .L_wpool_throttle_jump_at:
        .2byte 0x00A0
    .L_wpool_throttle_slow_above:
        .2byte 0x00B0
    .L_wpool_throttle_k24:
        .2byte 0x0AAB  /* 65536 / 24 */
        nop  /* align */
    .L_pool_throttle_phase_at:
        .4byte .L_wpool_throttle_phase
    .L_wpool_throttle_phase:
        .2byte 0x0000
        .2byte 0x0000
    .L_pool_06032AAC:
        .4byte 0x25C0D100
}
