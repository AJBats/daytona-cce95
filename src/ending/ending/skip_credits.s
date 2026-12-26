/* skip_credits: ours, not in CCE
 * Leaves the staff roll at a press of START, A or C, the buttons that leave the victory lane before it.
 * ending_frame calls it once a frame. r0 = 1 once the roll has faded out. */

/* Ultimate, skip_credits:
 * CCE's staff roll can't be left: 6,320 frames, a minute and three quarters. A press now fades the
 * picture and the music out, and then ending_frame ends as it does at the roll's last line, so the
 * name entry and the records follow as they always do.
 *
 * Only a press counts, not a button held since the race, and none counts before the roll has faded
 * in, so tapping on through the victory lane doesn't skip the roll unseen.
 */

    .global skip_credits
skip_credits:
    mov.l .L_skipping_at, r2
    mov.l .L_skip_fade_state_at, r1
    mov.b @r1, r3  /* 0 when no fade is running */
    tst r3, r3
    bf .L_roll_on
    mov.b @r2, r0
    tst r0, r0
    bf .L_faded_out
    mov.l .L_skip_pads_pressed_at, r3
    mov.w @r3, r3  /* buttons pressed this frame */
    mov.w .L_skip_buttons, r0
    tst r0, r3
    bt .L_roll_on
    mov #0x1, r0
    mov.b r0, @r2
    mov #0x3, r0  /* fade_step's fade to black */
    mov.b r0, @r1
    mov.l .L_skip_fade_cd_out_at, r3
    sts.l pr, @-r15
    jsr @r3
    nop
    lds.l @r15+, pr
.L_roll_on:
    rts
    mov #0x0, r0
.L_faded_out:
    rts
    mov #0x1, r0
.L_skip_buttons:
    .2byte 0x0E00  /* START, A, C */
    .balign 4
.L_skipping_at:
    .4byte skipping
.L_skip_fade_state_at:
    .4byte fade_state
.L_skip_pads_pressed_at:
    .4byte main_pads_pressed
.L_skip_fade_cd_out_at:
    .4byte main_fade_cd_out
    /* 1 once the roll is being left. The program is loaded from the disc for each roll, so it starts at 0. */
skipping:
    .byte 0x00
    .balign 4
