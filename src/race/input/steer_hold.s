/* steer_hold: ours, not in CCE
 * Gives the input step the pad's word of this tick and the last one together, for each player. */

/* Ultimate, steer_hold:
 * Input timing as DUSA has it (CCE input step 06036CEC: throttle, brake,
 * steering functions).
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

    .balign 4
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
    .balign 4
.L_pool_steer_hold_slots_at:
    .4byte .L_pool_steer_hold_slots
.L_pool_steer_hold_steer:
    .4byte throttle_throttle  /* throttle routine (patches/throttle.s) */
    /* == Ultimate: steer_hold == */
.L_pool_steer_hold_slots:
    .4byte 0x00000000
    .4byte 0x00000000
    .4byte 0x00000000
    .4byte 0x00000000
    .balign 4
