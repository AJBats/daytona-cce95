/* undrawn_step: ours, not in CCE
 * The drawing, left out of the extra steps a 50 Hz Saturn takes (src/main/main/pal_step.s). */

    .balign 4
undrawn_step_view:  /* draw_view */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_tween, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_undrawn_step_between
    mov.l .L_undrawn_step_draw_view, r0
    jmp @r0
    nop
.L_undrawn_step_between:
    bra tween_view
    nop
undrawn_step_view_two_player_start:  /* draw_view_two_player_start; r4, r5 its own */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_tween, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_undrawn_step_two_player_start
    sts.l pr, @-r15
    bsr tween_view_two_player_start
    nop
    lds.l @r15+, pr
.L_undrawn_step_two_player_start:
    mov.l .L_undrawn_step_draw_view_two_player_start, r0
    jmp @r0
    nop
undrawn_step_view_two_player:  /* draw_view_two_player; r4, r5 its own */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_tween, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_undrawn_step_two_player_between
    mov.l .L_undrawn_step_draw_view_two_player, r0
    jmp @r0
    nop
.L_undrawn_step_two_player_between:
    bra tween_view_two_player
    nop
undrawn_step_link_commands:  /* link_commands_call */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    sts.l pr, @-r15
    bsr tween_camera_back
    nop
    lds.l @r15+, pr
    mov.l .L_undrawn_step_link_commands_call, r0
    jmp @r0
    nop
undrawn_step_far_background:  /* far_background_step: it moves the sky at once */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_tween, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_undrawn_step_far_background
    mov.l .L_undrawn_step_mode, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_undrawn_step_far_background
    bra tween_far_background
    nop
.L_undrawn_step_far_background:
    mov.l .L_undrawn_step_far_background_step, r0
    jmp @r0
    nop
undrawn_step_out:
    rts
    nop
    .balign 4
.L_undrawn_step_extra:
    .4byte main_extra_step
.L_undrawn_step_mode:
    .4byte SHARED_MODE
.L_undrawn_step_tween:
    .4byte main_tween
.L_undrawn_step_far_background_step:
    .4byte far_background_step
.L_undrawn_step_draw_view:
    .4byte draw_view
.L_undrawn_step_draw_view_two_player_start:
    .4byte draw_view_two_player_start
.L_undrawn_step_draw_view_two_player:
    .4byte draw_view_two_player
.L_undrawn_step_link_commands_call:
    .4byte link_commands_call
