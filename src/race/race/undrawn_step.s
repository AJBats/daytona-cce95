/* undrawn_step: ours, not in CCE
 * The drawing, left out of the extra steps a 50 Hz Saturn takes (src/main/main/pal_step.s). */

    .balign 4
undrawn_step_view:  /* draw_view */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_draw_view, r0
    jmp @r0
    nop
undrawn_step_view_two_player_start:  /* draw_view_two_player_start; r4, r5 its own */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_draw_view_two_player_start, r0
    jmp @r0
    nop
undrawn_step_view_two_player:  /* draw_view_two_player; r4, r5 its own */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_draw_view_two_player, r0
    jmp @r0
    nop
undrawn_step_link_commands:  /* link_commands_call */
    mov.l .L_undrawn_step_extra, r0
    mov.b @r0, r0
    tst r0, r0
    bf undrawn_step_out
    mov.l .L_undrawn_step_link_commands_call, r0
    jmp @r0
    nop
undrawn_step_out:
    rts
    nop
    .balign 4
.L_undrawn_step_extra:
    .4byte main_extra_step
.L_undrawn_step_draw_view:
    .4byte draw_view
.L_undrawn_step_draw_view_two_player_start:
    .4byte draw_view_two_player_start
.L_undrawn_step_draw_view_two_player:
    .4byte draw_view_two_player
.L_undrawn_step_link_commands_call:
    .4byte link_commands_call
