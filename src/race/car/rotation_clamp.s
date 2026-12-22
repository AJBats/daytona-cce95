/* rotation_clamp: ours, not in CCE
 * The limit on how far the rear end turns the car back in a slide. */

    .balign 4
    /* == Ultimate: rotation_clamp == */
rotation_clamp_clamp:  /* r6 = rear rotation term, r5 = slip angle */
    mov #3, r4
    muls.w r4, r6
    neg r5, r5
    sts macl, r6  /* r6 = 3 x rotation */
    mov.w .L_wpool_rotation_clamp_third, r1
    cmp/pz r5
    bf rotation_clamp_negative
    muls.w r1, r5  /* r5 = -slip x 2/3 as r5 - floor(r5 / 3): */
    sts macl, r1  /* rounded away from 0, so a slip of one unit */
    shlr16 r1  /* still straightens */
    sub r1, r5
    cmp/gt r5, r6
    bf rotation_clamp_done
    rts
    mov r5, r6
rotation_clamp_negative:
    neg r5, r5
    muls.w r1, r5
    sts macl, r1
    shlr16 r1
    sub r1, r5
    neg r5, r5
    neg r6, r6
    cmp/gt r6, r5
    bf rotation_clamp_done
    mov r5, r6
rotation_clamp_done:
    rts
    nop
.L_wpool_rotation_clamp_third:
    .2byte 0x5556  /* 65536 / 3 rounded up: exact floor(x / 3) for x < 32768 */
    .balign 4
