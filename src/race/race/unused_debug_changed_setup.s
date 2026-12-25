/* unused_debug_changed_setup: CCE's 06030E44-06030EC7
 * Notes the two bytes for unused_debug_changed. Nothing calls it. */
    .global unused_debug_changed_setup
unused_debug_changed_setup:
    mov.l .L_pool_06030EA0, r2
    mov.w @r2, r3
    mov.l .L_pool_06030EA4, r1
    rts
    mov.w r3, @r1
.L_wpool_06030E4E:
    .2byte 0xFFFF
    .balign 4
.L_pool_06030E50:
    .4byte main_pause_cd
.L_COURSE_06030E54:
    .4byte COURSE
.L_pool_06030E58:
    .4byte SHARED_SONGS
.L_bgm_tables_bgm_endings_06030E5C:
    /* == Ultimate: bgm_tables == */
    .4byte bgm_tables_bgm_endings  /* was 0604F3CE */
.L_pool_06030E60:
    .4byte main_play_cd_once
.L_pool_06030E64:
    .4byte main_cd_fade_state
.L_pool_06030E68:
    .4byte main_play_cd_loop
.L_pool_06030E6C:
    .4byte main_stop_song
.L_pool_06030E70:
    .4byte main_set_sound_values
.L_TWO_PLAYER_06030E74:
    .4byte TWO_PLAYER
.L_pool_06030E78:
    .4byte VOICES_SAID
.L_pool_06030E7C:
    .4byte main_play_sound
.L_pool_06030E80:
    .4byte UNDER_ROOF_CHANGED
.L_CAMERA_CAR_06030E84:
    .4byte CAMERA_CAR
.L_pool_06030E88:
    .4byte UNDER_ROOF
.L_pool_06030E8C:
    .4byte UNDER_ROOF_WAS
.L_pool_06030E90:
    .4byte main_sound_command_88
.L_second_car_tick_slave_06030E94:
    .4byte second_car_tick_slave
.L_pool_06030E98:
    .4byte main_run_on_slave
.L_player_car_tick_06030E9C:
    .4byte player_car_tick
.L_pool_06030EA0:
    .4byte DAT_0603EA0A
.L_pool_06030EA4:
    .4byte DEBUG_SETUP_WAS_1
.L_pool_06030EA8:
    .4byte main_text_address
.L_pool_06030EAC:
    .4byte changed_text
.L_pool_06030EB0:
    .4byte main_print_text
.L_pool_06030EB4:
    .4byte DEBUG_SETUP_WAS_2
.L_pool_06030EB8:
    .4byte main_print_signed
.L_pool_06030EBC:
    .4byte slv_changed_text
.L_pool_06030EC0:
    .4byte main_wait_slave
.L_unused_debug_changed_06030EC4:
    .4byte unused_debug_changed
