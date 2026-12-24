/* program_flags_to_attract: CCE's 06019476-0601948D
 * Sets the program flags so that next_program goes on as after the attract. do_soft_reset uses it. */
    .global program_flags_to_attract
program_flags_to_attract:
    mov #0x2, r2
    mov.l .L_program_number_06019494, r1
    mov #0x0, r3
    mov.l .L_is_replay_060194D8, r0
    mov #0x1, r4
    mov.w r2, @r1
    mov.b r3, @r0
    mov.l .L_reset_leaves_game_060194AC, r3
    mov.b r4, @r3
    mov.l .L_menu_start_over_060194DC, r2
    rts
    mov.b r4, @r2
