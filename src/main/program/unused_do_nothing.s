/* unused_do_nothing: CCE's 0601948E-060194DF
 * Returns at once. */
    .global unused_do_nothing
unused_do_nothing:
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_program_number_06019494:
    .4byte program_number
.L_is_attract_06019498:
    .4byte is_attract
.L_load_sounds_0601949C:
    .4byte load_sounds
.L_pool_060194A0:
    .4byte 0x06028000
.L_load_file_060194A4:
    .4byte load_file
.L_DAT_06019794_060194A8:
    .4byte DAT_06019794
.L_reset_leaves_game_060194AC:
    .4byte reset_leaves_game
.L_attract_number_060194B0:
    .4byte attract_number
.L_DAT_060197AC_060194B4:
    .4byte DAT_060197AC
.L_DAT_060197A0_060194B8:
    .4byte DAT_060197A0
.L_pool_060194BC:
    .4byte 0x00220000
.L_DAT_060197B8_060194C0:
    .4byte DAT_060197B8
.L_DAT_060197C4_060194C4:
    .4byte DAT_060197C4
.L_DAT_060197D0_060194C8:
    .4byte DAT_060197D0
.L_DAT_060197E0_060194CC:
    .4byte DAT_060197E0
.L_DAT_060197EC_060194D0:
    .4byte DAT_060197EC
.L_not_loading_060194D4:
    .4byte not_loading
.L_is_replay_060194D8:
    .4byte is_replay
.L_menu_start_over_060194DC:
    .4byte menu_start_over
