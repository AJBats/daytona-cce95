/* ai_car_close_step: CCE's 0603EAAA-0603EBE1
 * A computer's car close to the player: follows the path's curve in its lane, on the ground under
 * its middle, with walls. */
    .global ai_car_close_step
ai_car_close_step:
    sts.l pr, @-r15
    mov.l .L_pool_0603EC18, r0
    add r0, r15
    mov r15, r13
    mov.l r0, @-r15
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov.l r13, @-r15
    mov.l @(124, gbr), r0
    mov.l r0, @-r15
    bsr ai_find_on_path
    mov r0, r4
    mov.l @r15+, r4
    mov.w @(128, gbr), r0
    shll2 r0
    mov r0, r5
    shll r5
    shll2 r0
    add r5, r0
    add r4, r0
    mov.l @(12, r0), r4
    mov #0x0, r5
    mov r4, r6
    xtrct r5, r4
    exts.w r4, r4
    mov.l @(36, r0), r1
    mov r1, r3
    xtrct r5, r1
    exts.w r1, r1
    mov.l @(96, gbr), r0
    sub r4, r1
    mov r0, r7
    dmuls.l r1, r7
    sts mach, r5
    sts macl, r0
    xtrct r5, r0
    add r4, r0
    mov.w r0, @(12, gbr)
    extu.w r6, r4
    exts.w r4, r4
    extu.w r3, r1
    exts.w r1, r1
    sub r4, r1
    dmuls.l r1, r7
    sts mach, r5
    sts macl, r0
    xtrct r5, r0
    add r4, r0
    mov.w r0, @(16, gbr)
    mov.w @(146, gbr), r0
    bsr ai_aim_in_lane
    mov r0, r5
    bsr ai_velocity
    nop
    mov #0x64, r7
    add r14, r7
    mov.l @(0, r7), r1
    mov.l @(8, r7), r3
    mov.l @(0, r14), r4
    mov.l @(8, r14), r6
    add r1, r4
    add r3, r6
    mov.l r4, @(0, r14)
    mov.l r6, @(8, r14)
    mov.l @(72, gbr), r0
    mov.l .L_pool_0603EC1C, r11
    tst r0, r0
    bt .L_0603EB38
    mov r3, r4
    bsr ai_face_along
    mov r1, r5
.L_0603EB38:
    mov.l .L_matrix_identity_0603EC20, r0
    jsr @r0
    mov.l @r15+, r4
    mov r4, r13
    mov #0x30, r6
    mov.l @r15+, r5
    add r13, r6
    mov.l @r15+, r4
    mov.l @(168, gbr), r0
    mov.l r6, @-r15
    mov.l .L_ground_at_0603EC24, r1
    jsr @r1
    mov r0, r7
    bsr ai_off_ground_push
    nop
    mov.l @r15+, r12
    bt .L_0603EBCE
    mov.l @(16, r12), r5
    mov.l @(12, r12), r6
    shlr16 r5
    mov #0x2, r1
    cmp/eq r5, r1
    movt r0
    mov.b r0, @(19, gbr)
    mov.w @(14, gbr), r0
    tst r5, r5
    bf .L_0603EB86
    mov.l @(76, gbr), r0
    mov r6, r7
    cmp/pz r0
    bf .L_0603EB78
    neg r7, r7
.L_0603EB78:
    add r7, r0
    mov.l @(12, r14), r5
    mov.l r0, @(76, gbr)
    bsr ai_place_in_lane
    extu.w r5, r5
    bra .L_0603EBCE
    nop
.L_0603EB86:
    neg r0, r0
    mov.l r6, @-r15
    mov.l r6, @(4, r14)
    mov r13, r4
    mov.l .L_matrix_rotate_y_0603EC28, r1
    jsr @r1
    extu.w r0, r0
    mov.l .L_transform_point_to_registers_0603EC2C, r0
    jsr @r0
    mov r12, r5
    mov r2, r4
    mov r1, r10
    mov r2, r11
    mov r3, r12
    mov.l .L_atan2_0603EC30, r0
    jsr @r0
    mov r1, r5
    mov r11, r4
    mov.w r0, @(16, gbr)
    mov.l .L_atan2_0603EC30, r0
    jsr @r0
    mov r12, r5
    neg r0, r0
    mov.w r0, @(12, gbr)
    mov r0, r2
    mov.l .L_pool_0603EC34, r5
    mov.l .L_sine_0603EC38, r1
    jsr @r1
    mov r0, r4
    dmuls.l r0, r5
    mov.l @r15+, r6
    sts mach, r4
    sts macl, r5
    xtrct r4, r5
    add r5, r6
    mov.l r6, @(4, r14)
.L_0603EBCE:
    bsr ai_wheels_turn
    nop
    bsr ai_speed_step
    nop
    bsr ai_lane_change_step
    nop
    mov.l @r15+, r0
    sub r0, r15
    bra ai_steer_step
    lds.l @r15+, pr
