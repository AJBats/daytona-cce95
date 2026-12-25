/* player_camera_step: CCE's 060349C8-06034A55
 * A tick of a player's camera: flip_camera_step while the car is flipping, else
 * chase_camera_step. */
    .global player_camera_step
player_camera_step:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_CAMERA_CAR_06034A24, r2
    mov.b r4, @r15
    mov.l @r2, r3
    mov.w .L_CAR_FLIP_060349E6, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bt .L_06034A2C
    add #0x4, r15
    mov.l .L_flip_camera_step_06034A28, r1
    jmp @r1
    lds.l @r15+, pr
.L_wpool_060349E2:
    .2byte 0x0700
.L_wpool_060349E4:
    .2byte 0x012C
.L_CAR_FLIP_060349E6:
    .2byte CAR_FLIP
    .balign 4
.L_SCENE_TICKS_060349E8:
    .4byte SCENE_TICKS
.L_GOAL_STEP_060349EC:
    .4byte GOAL_STEP
.L_stop_sounds_060349F0:
    .4byte stop_sounds
.L_hud_off_060349F4:
    .4byte hud_off
.L_pool_060349F8:
    .4byte main_tasks_init
.L_pool_060349FC:
    .4byte SCREEN_FILE
.L_pool_06034A00:
    .4byte result_bin_name_F678
.L_pool_06034A04:
    .4byte main_load_blocks
.L_game_over_letters_start_06034A08:
    .4byte game_over_letters_start
.L_play_song_other_way_06034A0C:
    .4byte play_song_other_way
.L_PADS_06034A10:
    .4byte PADS
.L_game_over_letters_finish_06034A14:
    .4byte game_over_letters_finish
.L_fade_out_06034A18:
    .4byte fade_out
.L_game_over_letters_step_06034A1C:
    .4byte game_over_letters_step
.L_FADE_STATE_06034A20:
    .4byte FADE_STATE
.L_CAMERA_CAR_06034A24:
    .4byte CAMERA_CAR
.L_flip_camera_step_06034A28:
    .4byte flip_camera_step
.L_06034A2C:
    mov.b @r15, r5
    mov r5, r3
    mov.b @r15, r4
    shll r5
    mov.l .L_chase_camera_step_06034B64, r2
    add r3, r5
    mov.l .L_PADS_06034B60, r3
    shll2 r5
    exts.b r5, r5
    add r3, r5
    jsr @r2
    extu.b r4, r4
    mov.l .L_CAMERA_06034B68, r2
    mov #0x0, r1
    mov.l @r2, r3
    mov #0x42, r0
    mov.w r1, @(r0, r3)
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
