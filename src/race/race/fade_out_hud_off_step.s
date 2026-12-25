/* fade_out_hud_off_step: CCE's 06031BE2-06031C83
 * fade_out_step with the HUD taken off first. */
    .global fade_out_hud_off_step
fade_out_hud_off_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_GOAL_STEP_06031C6C, r12
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_06031BFE
    mov r13, r14
    cmp/eq #0x1, r0
    bt .L_06031C20
    bra .L_06031C2A
    nop
.L_06031BFE:
    mov #0x6, r1
    mov.l .L_CAMERA_CAR_06031C48, r2
    mov #CAR_MODE, r0
    mov.l @r2, r3
    mov.l r1, @(r0, r3)
    mov.l .L_hud_off_06031C40, r3
    jsr @r3
    nop
    mov.l .L_SCENE_TICKS_06031C78, r2
    mov.l .L_pool_06031C44, r3
    mov.w r13, @r2
    mov.l .L_fade_out_06031C7C, r1
    jsr @r1
    mov.b r13, @r3
    mov.b @r12, r3
    add #0x1, r3
    mov.b r3, @r12
.L_06031C20:
    mov.l .L_FADE_STATE_06031C80, r1
    mov.b @r1, r2
    tst r2, r2
    bf .L_06031C2A
    mov #0x1, r14
.L_06031C2A:
    mov r14, r0
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06031C36:
    .2byte 0xFFFF
    .balign 4
.L_play_goal_music_06031C38:
    .4byte play_goal_music
.L_stop_sounds_06031C3C:
    .4byte stop_sounds
.L_hud_off_06031C40:
    .4byte hud_off
.L_pool_06031C44:
    .4byte STEERING_ALLOWED
.L_CAMERA_CAR_06031C48:
    .4byte CAMERA_CAR
.L_pool_06031C4C:
    .4byte PLAYER_AHEAD
.L_draw_win_and_lose_06031C50:
    .4byte draw_win_and_lose
.L_player_chase_camera_step_06031C54:
    .4byte player_chase_camera_step
.L_CAMERA_06031C58:
    .4byte CAMERA
.L_change_view_06031C5C:
    .4byte change_view
.L_camera_script_reset_06031C60:
    .4byte camera_script_reset
.L_goal_camera_step_06031C64:
    .4byte goal_camera_step
.L_COURSE_OBJECTS_ON_06031C68:
    .4byte COURSE_OBJECTS_ON
.L_GOAL_STEP_06031C6C:
    .4byte GOAL_STEP
.L_pool_06031C70:
    .4byte main_tasks_init
.L_CURRENT_PLAYER_06031C74:
    .4byte CURRENT_PLAYER
.L_SCENE_TICKS_06031C78:
    .4byte SCENE_TICKS
.L_fade_out_06031C7C:
    .4byte fade_out
.L_FADE_STATE_06031C80:
    .4byte FADE_STATE
