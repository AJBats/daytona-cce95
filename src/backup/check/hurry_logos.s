/* hurry_logos: ours, not in CCE
 * Once a button is pressed the logos go five times as fast. check_frame calls it before each step,
 * with the state in r0, which it keeps, and state_ticks' address in r14. */

/* Ultimate, logo_skip:
 * Any button hurries the logos the backup check shows first: the SEGA SPORTS logo and the
 * trademark notice fading in (and, after the attract times out, the logos it shows again).
 *
 * check_frame steps check_state through the logos on frame counts (state_ticks): states 1-3 a
 * picture fading in (to exactly 85), holding (past 120) and fading out (past 85), 4-6 the SEGA
 * SPORTS logo the same way (fading in past 85), 7 the trademark fading in (past 85). fade_step
 * moves the brightness by 3 a frame, 85 frames from black. Nothing else happens in those states;
 * the backup check comes after (states 11 and 12) and is not touched.
 *
 * A button pressed in states 1-7 starts the hurry: from then on the frame counts go 5 a frame and
 * the fades step 15, so each wait and fade takes a fifth as long and the logos still show. State 0,
 * the first frame, clears it. Outside states 1-7 the fades step CCE's 3.
 */

    .global hurry_logos
hurry_logos:
    mov.l .L_hurrying_at, r2
    tst r0, r0
    bf .L_not_first
    mov #0x0, r1
    mov.b r1, @r2  /* state 0: no hurry yet */
.L_not_first:
    mov #0x3, r1  /* the fade's step, CCE's */
    add #-0x1, r0
    tst #0xF8, r0  /* states 1-8 (8 never comes): the logos */
    bf/s .L_set_step
    add #0x1, r0
    mov.b @r2, r1
    tst r1, r1
    bf .L_hurry
    mov.l .L_pads_pressed_at, r1
    mov.w @r1, r1  /* buttons pressed this frame */
    tst r1, r1
    bt/s .L_set_step
    mov #0x3, r1
    mov #0x1, r1
    mov.b r1, @r2  /* any button: hurry from here on */
.L_hurry:
    mov.w @r14, r1  /* the frame count goes 5 a frame (the state adds 1) */
    add #0x4, r1
    cmp/eq #0x1, r0  /* state 1 waits for exactly 85 */
    bf .L_set_ticks
    mov #0x54, r2
    cmp/gt r2, r1
    bf .L_set_ticks
    mov r2, r1
.L_set_ticks:
    mov.w r1, @r14
    mov #0xF, r1  /* and the fades step 15 */
.L_set_step:
    mov.l .L_fade_speed_at, r2
    rts
    mov.w r1, @r2
    .balign 4
.L_hurrying_at:
    .4byte hurrying
.L_pads_pressed_at:
    .4byte main_pads_pressed
.L_fade_speed_at:
    .4byte fade_speed
    /* 1 once a button has been pressed. */
hurrying:
    .byte 0x00
    .balign 4
