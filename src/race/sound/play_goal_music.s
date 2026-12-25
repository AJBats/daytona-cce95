/* play_goal_music: CCE's 06030BA4-06030C23
 * The music at the goal, by course and the song picked. */
    .global play_goal_music
play_goal_music:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06030C18, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_COURSE_06030BFC, r2
    mov.l .L_pool_06030C00, r0
    mov.b @r2, r4
    mov.l .L_bgm_tables_bgm_goals_06030C1C, r5
    extu.b r4, r4
    mov.b @(r0, r4), r0
    mov.b @(r0, r5), r14
    extu.b r14, r3
    tst r3, r3
    bf .L_06030BC8
    mov r4, r14
    add r5, r14
    mov.b @r14, r14
.L_06030BC8:
    mov.l .L_pool_06030C20, r3
    jsr @r3
    extu.b r14, r4
    mov #0x0, r2
    mov.l .L_pool_06030C14, r3
    mov.b r2, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_CAR_TYPE_06030BDA:
    .2byte CAR_TYPE
.L_CAR_ENGINE_RPM_06030BDC:
    .2byte CAR_ENGINE_RPM
.L_wpool_06030BDE:
    .2byte 0x0080
.L_wpool_06030BE0:
    .2byte 0x017A
.L_wpool_06030BE2:
    .2byte 0xFFFF
    .balign 4
.L_pool_06030BE4:
    .4byte main_send_sound_command
.L_pool_06030BE8:
    .4byte main_sound_command_88
.L_SOUND_ON_06030BEC:
    .4byte SOUND_ON
.L_CAMERA_CAR_06030BF0:
    .4byte CAMERA_CAR
.L_CAMERA_06030BF4:
    .4byte CAMERA
.L_tyre_sound_tyres_06030BF8:
    /* == Ultimate: tyre_sound == */
    .4byte tyre_sound_tyres  /* was 06007940, called from 06030B70 */
.L_COURSE_06030BFC:
    .4byte COURSE
.L_pool_06030C00:
    .4byte SHARED_SONGS
.L_bgm_tables_bgm_songs_06030C04:
    /* == Ultimate: bgm_tables == */
    .4byte bgm_tables_bgm_songs  /* was 0604F3BC */
.L_pool_06030C08:
    .4byte main_play_cd_loop_keep_volume
.L_pool_06030C0C:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_06030C10:
    .4byte main_set_cd_volume
.L_pool_06030C14:
    .4byte main_cd_fade_state
.L_pool_06030C18:
    .4byte main_pause_cd
.L_bgm_tables_bgm_goals_06030C1C:
    /* == Ultimate: bgm_tables == */
    .4byte bgm_tables_bgm_goals  /* was 0604F3C5 */
.L_pool_06030C20:
    .4byte main_play_cd_once
