/* reset_program_flags: CCE's 0601925C-06019279
 * Sets the flags that say which program runs, as at the start. */
    .global reset_program_flags
reset_program_flags:
    mov.l .L_program_number_0601939C, r3
    mov #0x0, r4
    mov.l .L_attract_number_060193A0, r2
    mov.w r4, @r3
    mov.b r4, @r2
    mov #0x1, r3
    mov.l .L_reset_leaves_game_060193A8, r0
    mov.l .L_is_replay_060193A4, r1
    mov.l .L_menu_start_over_060193AC, r2
    mov.b r4, @r1
    mov.b r3, @r0
    mov.b r4, @r2
    mov.l .L_race_was_left_060193B0, r3
    rts
    mov.b r4, @r3
