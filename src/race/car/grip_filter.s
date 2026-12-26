/* grip_filter: ours, not in CCE
 * Eases the tyres' grip limits. */

/* Ultimate, grip_filter:
 * Tyre grip-limit filter (end of CCE 060354A0, DUSA 0602C690), Hornet path.
 *
 * DUSA, 20 Hz: limit += (target - limit) / 4 for both axles (+0x140/+0x144).
 * CCE (+0xF4/+0xF8) keeps / 4 at 30 Hz for cars with +0x1CB == 2 (the
 * Hornet) and / 16 for the rest. 30 Hz equivalent of DUSA's: keep
 * (3/4)^(2/3) of the gap per tick, i.e. step 0.1747. The other cars' / 16 is
 * read as if written into DUSA's 20 Hz code (car_traits): keep
 * (15/16)^(2/3) of the gap, step 0.0421.
 * The Gallop (the only car with +0x1CB == 1) follows by an eighth in DUSA's 20 Hz: keep (7/8)^(2/3), step
 * 0.0852, half the Hornet's. At CCE's sixteenth its rear let go too slowly on a drop from 4th to 1st, and it
 * ran out to the wall of Three Seven's turn 3 (docs/driving_model.md, the Gallop's power slide).
 * Evidence (straight braking, throttle released, patches 16-17 in): with
 * CCE's 1/4 the rear limit fell faster than DUSA's (75.1 vs 86.5 at frame
 * 18) and the rear locked 2 frames early; converted, it tracks DUSA's within
 * 2% (88.4, 78.0, 68.8 vs 86.5, 76.8, 68.0) and locks on the same frame.
 * Called from 060355F2 with r0 = car, r1 = 0xF4, r10/r11 = targets;
 * returns r1 = 0xF4, r3 = 0xF8, r2/r4 = new limits for the caller to store.
 *
 * Space: CCE's original throttle function (06036FDE), unused since patch 17
 * (its only caller goes through the patched literal 06036DEC). The word at
 * 06037014 stays: the function before it loads that literal.
 */

    .balign 4
    /* == Ultimate: grip_filter == */
grip_filter_grip_filter:
    mov r1, r3
    add #4, r3  /* 0xF8 */
    mov.l @(r0, r1), r2
    mov.l @(r0, r3), r4
    sub r2, r10
    sub r4, r11
    mov.w .L_wpool_grip_filter_slide_path, r5
    mov.b @(r0, r5), r6
    mov #2, r5
    cmp/eq r6, r5
    mov.l .L_pool_grip_filter_k, r5
    bt grip_filter_scale
    tst r6, r6
    mov.l .L_pool_grip_filter_k_other, r5
    bt grip_filter_scale
    mov.l .L_pool_grip_filter_k_gallop, r5
grip_filter_scale:
    dmuls.l r5, r10
    sts mach, r6
    sts macl, r10
    xtrct r6, r10  /* (target - limit) x step */
    dmuls.l r5, r11
    sts mach, r6
    sts macl, r11
    xtrct r6, r11
    add r10, r2
    rts
    add r11, r4
.L_wpool_grip_filter_slide_path:
    .2byte CAR_SLIDE_KIND
    .balign 4
.L_pool_grip_filter_k:
    .4byte 0x00002CB9  /* 1 - (3/4)^(2/3) = 0.17470, x 65536 */
.L_pool_grip_filter_k_other:
    .4byte 0x00000AC8  /* 1 - (15/16)^(2/3) = 0.04211, x 65536 */
.L_pool_grip_filter_k_gallop:
    .4byte 0x000015CE  /* 1 - (7/8)^(2/3) = 0.08517, x 65536 */
    .balign 4
