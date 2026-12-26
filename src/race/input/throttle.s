/* throttle: ours, not in CCE
 * The gas pedal from its button. */

/* Ultimate, throttle:
 * Throttle input, DUSA's at 30 Hz (CCE 06036FDE; DUSA 0602FE6E/0602FEAC).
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
 */

    .balign 4
    /* == Ultimate: throttle == */
throttle_throttle:
    mov #1, r5
    mov #KEYS_GAS, r2  /* key config: throttle mask at +0x18 */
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
    mov #CAR_PLAYER, r6  /* slow phase: -1 on two ticks of three */
    add r0, r6
    mov.b @r6, r6
    mov.l .L_pool_throttle_state_at, r7
    shll2 r6
    shll r6
    add r7, r6
    add #4, r6  /* the player's count */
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
    .2byte CAR_GAS_PRESSED
.L_wpool_throttle_raw_field:
    .2byte CAR_THROTTLE_RAW
.L_wpool_throttle_full:
    .2byte 0x00B8
.L_wpool_throttle_jump_at:
    .2byte 0x00A0
.L_wpool_throttle_slow_above:
    .2byte 0x00B0
.L_wpool_throttle_k24:
    .2byte 0x0AAB  /* 65536 / 24 */
    nop  /* align */
    .balign 4
.L_pool_throttle_state_at:
    .4byte PLAYER_INPUT_STATE
    .balign 4
