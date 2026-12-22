/* rotation_atan: ours, not in CCE
 * The angles the front and the rear end turn the car by, as DUSA works them out. */

/* Ultimate, rotation_atan:
 * Core step rotation terms (CCE 06035F48, DUSA 0602D43C), computed DUSA's way.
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

    .balign 4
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
    .2byte CAR_FRONT_SLIP
    nop  /* align */
    .balign 4
.L_pool_rotation_atan_table:
    .4byte DAT_0604C33C
.L_pool_rotation_atan_atan2:
    .4byte atan2
.L_pool_rotation_atan_half:
    .4byte 0x00008000
.L_pool_rotation_atan_divide:
    .4byte divide_int
.L_pool_rotation_atan_yaw_keep:
    .4byte 0x00002D2D  /* 3/17, x 65536 */
    .balign 4
