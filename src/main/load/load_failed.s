/* load_failed: CCE's 0600609E-06006121
 * What load_file does when its tries are used up: leaves the game (leave_game), or ends the link
 * first. */
    .global load_failed
load_failed:
    sts.l pr, @-r15
    mov.l .L_link_mode_on_060060F4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06006114
    mov.l .L_set_link_error_060060F8, r2
    jsr @r2
    mov #0x1, r4
    mov.w .L_wpool_060060D6, r3
    mov.l .L_xband_error_060060FC, r2
    mov.w r3, @r2
    mov.l .L_xband_on_06006104, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_060060C8
    mov.l .L_xband_say_goodbye_06006108, r3
    jsr @r3
    nop
    mov.l .L_xband_leave_0600610C, r1
    jmp @r1
    lds.l @r15+, pr
.L_060060C8:
    mov.l .L_link_say_goodbye_06006110, r3
    jsr @r3
    nop
    mov #0x1, r4
    mov.l .L_leave_game_06006100, r2
    jmp @r2
    lds.l @r15+, pr
.L_wpool_060060D6:
    .2byte 0xFD9E
    .balign 4
.L_queue_files_060060D8:
    .4byte queue_files
.L_queue_states_060060DC:
    .4byte queue_states
.L_gfs_close_060060E0:
    .4byte gfs_close
.L_load_result_060060E4:
    .4byte load_result
.L_not_loading_060060E8:
    .4byte not_loading
.L_cd_get_flags_060060EC:
    .4byte cd_get_flags
.L_cd_flags_at_change_060060F0:
    .4byte cd_flags_at_change
.L_link_mode_on_060060F4:
    .4byte link_mode_on
.L_set_link_error_060060F8:
    .4byte set_link_error
.L_xband_error_060060FC:
    .4byte xband_error
.L_leave_game_06006100:
    .4byte leave_game
.L_xband_on_06006104:
    .4byte xband_on
.L_xband_say_goodbye_06006108:
    .4byte xband_say_goodbye
.L_xband_leave_0600610C:
    .4byte xband_leave
.L_link_say_goodbye_06006110:
    .4byte link_say_goodbye
.L_06006114:
    mov.l .L_leave_game_06006168, r2
    mov #0x1, r4
    jmp @r2
    lds.l @r15+, pr
FUN_0600611C:
    lds.l @r15+, pr
    rts
    nop
