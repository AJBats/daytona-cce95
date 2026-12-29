/* leave_sound_page: CCE's 06032EC4-06032F73
 * Stops the test's music and goes back to the options. */
    .global leave_sound_page
leave_sound_page:
    sts.l pr, @-r15
    mov.l .L_pool_06032F30, r3
    jsr @r3
    nop
    mov.l .L_pool_06032F2C, r2
    jsr @r2
    mov #0x1, r4
    mov.l .L_sound_test_loaded_06032F4C, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_06032EE6
    mov.l .L_pool_06032F50, r3
    jsr @r3
    mov #0x2, r4
    mov.l .L_sound_test_loaded_06032F4C, r3
    mov #0x2, r2
    mov.b r2, @r3
.L_06032EE6:
    mov #0x0, r6
    mov.l .L_pool_06032F54, r2
    mov #0x1, r5
    jsr @r2
    mov r6, r4
    mov.l .L_pool_06032F54, r3
    mov #0x1, r6
    mov #0x0, r5
    jsr @r3
    mov r5, r4
    mov #0x5, r2
    mov.l .L_select_state_06032F58, r3
    mov.l .L_save_output_setting_06032F44, r1
    jsr @r1
    mov.b r2, @r3
    mov.l .L_clear_layers_06032F5C, r3
    jsr @r3
    nop
    mov.l .L_pool_06032F60, r1
    mov.l .L_pool_06032F64, r5
    mov.l .L_pool_06032F68, r4
    mov.l .L_copy_bytes_06032F6C, r3
    jsr @r3
    mov.l @r1, r6
    /* == Ultimate: ultimate_settings == */
    mov.l .L_load_ultimate_chars_2_at, r2
    jsr @r2
    nop
    mov.l .L_light_option_rows_06032F70, r2
    jmp @r2
    lds.l @r15+, pr
.L_wpool_06032F1C:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_pool_06032F20:
    .4byte CHARS_TEXT
.L_pool_06032F24:
    .4byte MAP_NBG3
.L_draw_picture_06032F28:
    .4byte draw_picture
.L_pool_06032F2C:
    .4byte main_pause_cd
.L_pool_06032F30:
    .4byte main_tasks_init
    /* == Ultimate: bgm_menu == */
.L_pool_06032F34:
    .4byte OPT_OUR_SONG_TRACKS  /* the track table, was 0603FCF8 */
.L_pool_06032F38:
    .4byte main_play_cd_once
.L_pool_06032F3C:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_06032F40:
    .4byte main_set_cd_volume
.L_save_output_setting_06032F44:
    .4byte save_output_setting
.L_skipped_sound_tests_06032F48:
    .4byte skipped_sound_tests
.L_sound_test_loaded_06032F4C:
    .4byte sound_test_loaded
.L_pool_06032F50:
    .4byte main_load_sounds
.L_pool_06032F54:
    .4byte main_play_sound
.L_select_state_06032F58:
    .4byte select_state
.L_clear_layers_06032F5C:
    .4byte clear_layers
.L_pool_06032F60:
    .4byte OPT_ROWS_SIZE
.L_pool_06032F64:
    .4byte CHARS_OPTIONS
.L_pool_06032F68:
    .4byte OPT_ROWS_CHARS
.L_copy_bytes_06032F6C:
    .4byte copy_bytes
.L_light_option_rows_06032F70:
    .4byte light_option_rows
.L_load_ultimate_chars_2_at:
    .4byte load_ultimate_chars
