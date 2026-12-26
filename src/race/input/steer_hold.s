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
 * function gets it too. The previous word is in PLAYER_INPUT_STATE, by
 * CAR_PLAYER (the input step runs once a tick for each player's car, and
 * only for players' cars).
 */

    .balign 4
    /* == Ultimate: steer_hold == */
steer_hold_steer_hold:
    mov #CAR_PLAYER, r3
    add r0, r3
    mov.b @r3, r3
    mov.l .L_pool_steer_hold_state_at, r2
    shll2 r3
    shll r3
    add r3, r2  /* the player's PLAYER_INPUT_STATE */
    mov.l @r2, r3  /* pad word at the previous tick */
    extu.w r1, r4
    mov.l r4, @r2
    or r3, r1
    mov.l .L_pool_steer_hold_steer, r12
    jmp @r12
    nop
    .balign 4
.L_pool_steer_hold_state_at:
    .4byte PLAYER_INPUT_STATE
.L_pool_steer_hold_steer:
    .4byte throttle_throttle  /* throttle routine (throttle) */
/* What the input step keeps from tick to tick, 8 bytes a player: the two cars' ticks can run at once, on the two
 * CPUs. car_setup clears it, so a race and its replay or ghost start alike. */
PLAYER_INPUT_STATE:
    .4byte 0, 0  /* l: the last tick's pad word; b at +4: throttle's count to 3, +5 and +6: grid_pedals', gas and brake */
    .4byte 0, 0  /* player 2 or the ghost */
