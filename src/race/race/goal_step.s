/* goal_step: CCE's 06031848-06031A07
 * The race's goal state, a tick at a time: goal music, the car handed to the computer, the
 * banners' in and out, then waiting for the player. Returns 1 when over. */
    .global goal_step
goal_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_SCENE_TICKS_06031954, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r13, r10
    mov.l .L_GOAL_STEP_06031950, r12
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_CAMERA_CAR_06031948, r8
    add #-0x4, r15
    mov.l .L_GOAL_WAIT_0603194C, r9
    mov.b r4, @r15
    mov.b @r15, r11
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_0603188A
    extu.b r11, r11
    cmp/eq #0x1, r0
    bt .L_060318DC
    cmp/eq #0x2, r0
    bt .L_06031904
    cmp/eq #0x3, r0
    bt .L_06031926
    cmp/eq #0x4, r0
    bf .L_06031886
    bra .L_0603198C
    nop
.L_06031886:
    bra .L_060319F2
    nop
.L_0603188A:
    mov.l .L_play_goal_music_06031958, r3
    jsr @r3
    nop
    mov.l .L_stop_sounds_0603195C, r2
    jsr @r2
    nop
    mov.l .L_hud_off_06031960, r3
    jsr @r3
    nop
    mov.w r13, @r14
    mov #0x2, r1
    mov.l .L_pool_06031964, r3
    mov.b @r3, r2
    cmp/gt r1, r2
    bt .L_060318BC
    mov.l .L_COURSE_06031968, r2
    mov.b @r2, r0
    mov.l .L_pool_0603196C, r3
    extu.b r0, r0
    mov.b @(r0, r3), r3
    shll r3
    mov.l .L_pool_06031970, r0
    mov.w @(r0, r3), r1
    bra .L_060318C0
    mov.w r1, @r9
.L_060318BC:
    mov.w .L_wpool_06031944, r2
    mov.w r2, @r9
.L_060318C0:
    mov.b @r15, r3
    extu.b r3, r3
    mov.l .L_pool_06031974, r0
    mov.b r13, @(r0, r3)
    mov.l .L_goal_letters_start_06031978, r3
    jsr @r3
    nop
    mov #0x6, r3
    mov.l @r8, r2
    mov #CAR_MODE, r0
    mov.l r3, @(r0, r2)
    mov.b @r12, r2
    add #0x1, r2
    mov.b r2, @r12
.L_060318DC:
    mov.l .L_player_chase_camera_step_0603197C, r3
    jsr @r3
    mov r11, r4
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r3
    mov #0x12, r2
    cmp/gt r2, r3
    bt .L_060318F4
    bra .L_060319F2
    nop
.L_060318F4:
    mov.w r13, @r14
    mov.l .L_change_view_06031980, r1
    jsr @r1
    mov #0x2, r4
    mov.b @r12, r3
    add #0x1, r3
    bra .L_060319F2
    mov.b r3, @r12
.L_06031904:
    mov.l .L_player_chase_camera_step_0603197C, r3
    jsr @r3
    mov r11, r4
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r3
    mov #0x12, r2
    cmp/gt r2, r3
    bf .L_060319F2
    mov.l .L_camera_script_reset_06031984, r1
    jsr @r1
    mov.w r13, @r14
    mov.b @r12, r3
    add #0x1, r3
    bra .L_060319F2
    mov.b r3, @r12
.L_06031926:
    mov.l .L_goal_camera_step_06031988, r1
    jsr @r1
    nop
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov #0x3C, r2
    mov.w @r14, r3
    cmp/gt r2, r3
    bf .L_060319F2
    mov.w r13, @r14
    mov.b @r12, r1
    add #0x1, r1
    bra .L_060319F2
    mov.b r1, @r12
.L_wpool_06031944:
    .2byte 0x00D2
.L_wpool_06031946:
    .2byte 0xFFFF
    .balign 4
.L_CAMERA_CAR_06031948:
    .4byte CAMERA_CAR
.L_GOAL_WAIT_0603194C:
    .4byte GOAL_WAIT
.L_GOAL_STEP_06031950:
    .4byte GOAL_STEP
.L_SCENE_TICKS_06031954:
    .4byte SCENE_TICKS
.L_play_goal_music_06031958:
    .4byte play_goal_music
.L_stop_sounds_0603195C:
    .4byte coach_goal  /* stop_sounds, and what the coach has to say */
.L_hud_off_06031960:
    .4byte hud_off
.L_pool_06031964:
    .4byte SHARED_MODE
.L_COURSE_06031968:
    .4byte COURSE
.L_pool_0603196C:
    .4byte SHARED_SONGS
.L_pool_06031970:
    /* == Ultimate: bgm_tables == */
    .4byte .L_wpool_bgm_tables_bgm_goal_words  /* was 0604F49C */
.L_pool_06031974:
    .4byte STEERING_ALLOWED
.L_goal_letters_start_06031978:
    .4byte goal_letters_start
.L_player_chase_camera_step_0603197C:
    .4byte player_chase_camera_step
.L_change_view_06031980:
    .4byte change_view
.L_camera_script_reset_06031984:
    .4byte camera_script_reset
.L_goal_camera_step_06031988:
    .4byte goal_camera_step
.L_0603198C:
    mov.l .L_goal_camera_step_06031A38, r2
    jsr @r2
    nop
    mov.w @r14, r3
    add #0x1, r3
    mov.w r3, @r14
    mov.w @r14, r0
    cmp/eq #0x5A, r0
    bf .L_060319B4
    mov #0xA, r3
    mov.l @r8, r2
    mov #CAR_MODE, r0
    mov.l r3, @(r0, r2)
    mov.l @r8, r2
    mov.l .L_pool_06031A3C, r3
    jsr @r3
    mov.l r13, @(CAR_KMH, r2)
    mov #0x1, r2
    mov.l .L_pool_06031A40, r3
    mov.b r2, @r3
.L_060319B4:
    mov.w @r14, r1
    mov #0x5A, r3
    cmp/ge r3, r1
    bf .L_060319C2
    mov.l .L_COURSE_OBJECTS_ON_06031A44, r1
    bra .L_060319D2
    mov.b r13, @r1
.L_060319C2:
    mov.l .L_pool_06031A48, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq r0, r11
    bf .L_060319D2
    mov.l .L_goal_letters_step_06031A4C, r1
    jsr @r1
    nop
.L_060319D2:
    mov.w @r14, r4
    mov.w @r9, r3
    cmp/gt r3, r4
    bt .L_060319EC
    mov #0x5A, r3
    cmp/gt r3, r4
    bf .L_060319F2
    mov.l .L_PADS_06031A50, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_06031A34, r2
    extu.w r0, r0
    tst r2, r0
    bt .L_060319F2
.L_060319EC:
    mov.w r13, @r14
    mov #0x1, r10
    mov.b r13, @r12
.L_060319F2:
    mov r10, r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
