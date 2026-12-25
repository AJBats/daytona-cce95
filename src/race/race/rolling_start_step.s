/* rolling_start_step: CCE's 060312E0-060313FB
 * start_step's part for the rolling start: the sign for the gas, and the camera. */
    .global rolling_start_step
rolling_start_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_TWO_CARS_060313C8, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_060312FA
    mov r4, r14
    extu.b r14, r0
    cmp/eq #0x1, r0
    bt .L_060313BA
.L_060312FA:
    extu.b r14, r0
    mov.l .L_START_COUNTDOWN_060313CC, r11
    mov #0x5A, r2
    shll r0
    mov.w @(r0, r11), r3
    cmp/gt r2, r3
    bf/s .L_06031394
    extu.b r14, r13
    mov.l .L_CAMERA_CAR_060313D0, r3
    mov.w .L_CAR_GAS_PRESSED_060313C6, r0
    mov.l @r3, r1
    mov.l @(r0, r1), r0
    tst r0, r0
    bt .L_0603131A
    bra .L_0603131C
    mov #0x1, r4
.L_0603131A:
    mov #0x0, r4
.L_0603131C:
    mov.l .L_TWO_PLAYER_060313D4, r2
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0603133A
    extu.b r4, r12
    mov.l .L_pool_060313D8, r0
    mov.b @r0, r1
    extu.b r1, r1
    cmp/eq r1, r13
    bf .L_06031342
    mov.l .L_draw_gas_sign_060313DC, r1
    jsr @r1
    mov r12, r4
    bra .L_06031342
    nop
.L_0603133A:
    mov r12, r5
    mov.l .L_draw_gas_sign_two_player_060313E0, r1
    jsr @r1
    mov r13, r4
.L_06031342:
    extu.b r14, r0
    shll r0
    mov.w @(r0, r11), r0
    cmp/eq #0x5B, r0
    bf .L_06031364
    mov.l .L_TWO_PLAYER_060313D4, r3
    mov.b @r3, r0
    tst r0, r0
    bf .L_0603135E
    mov.l .L_pool_060313D8, r1
    mov.b @r1, r2
    extu.b r2, r2
    cmp/eq r2, r13
    bf .L_06031364
.L_0603135E:
    mov.l .L_clear_gas_sign_060313E4, r3
    jsr @r3
    nop
.L_06031364:
    mov.l .L_IS_REPLAY_060313E8, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06031376
    mov.l .L_replay_controls_step_060313EC, r2
    jsr @r2
    nop
    bra .L_0603137C
    nop
.L_06031376:
    mov.l .L_rolling_start_camera_step_060313F0, r2
    jsr @r2
    nop
.L_0603137C:
    extu.b r14, r0
    shll r0
    mov.w @(r0, r11), r0
    cmp/eq #0x5B, r0
    bf .L_060313BA
    lds.l @r15+, pr
    mov.l .L_color_offset_on_060313F4, r2
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_06031394:
    mov.l .L_IS_REPLAY_060313E8, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060313AA
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l .L_replay_controls_step_060313EC, r1
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_060313AA:
    mov r13, r4
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l .L_player_chase_camera_step_060313F8, r1
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_060313BA:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_GAS_PRESSED_060313C6:
    .2byte CAR_GAS_PRESSED
    .balign 4
.L_TWO_CARS_060313C8:
    .4byte TWO_CARS
.L_START_COUNTDOWN_060313CC:
    .4byte START_COUNTDOWN
.L_CAMERA_CAR_060313D0:
    .4byte CAMERA_CAR
.L_TWO_PLAYER_060313D4:
    .4byte TWO_PLAYER
.L_pool_060313D8:
    .4byte SHARED_LINK_PLAYER
.L_draw_gas_sign_060313DC:
    .4byte draw_gas_sign
.L_draw_gas_sign_two_player_060313E0:
    .4byte draw_gas_sign_two_player
.L_clear_gas_sign_060313E4:
    .4byte clear_gas_sign
.L_IS_REPLAY_060313E8:
    .4byte IS_REPLAY
.L_replay_controls_step_060313EC:
    .4byte replay_controls_step
.L_rolling_start_camera_step_060313F0:
    .4byte rolling_start_camera_step
.L_color_offset_on_060313F4:
    .4byte color_offset_on
.L_player_chase_camera_step_060313F8:
    .4byte player_chase_camera_step
