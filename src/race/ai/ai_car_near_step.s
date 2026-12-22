/* ai_car_near_step: CCE's 0603E952-0603E9A3
 * A computer's car next to the player: follows the path's curve in its lane, with walls and the
 * ground under each wheel. */
    .global ai_car_near_step
ai_car_near_step:
    sts.l pr, @-r15
    mov.l @(124, gbr), r0
    bsr ai_find_on_path
    mov r0, r4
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
    bsr ai_wheels_turn
    nop
    bsr ai_on_ground
    nop
    bsr ai_lane_change_step
    nop
    bsr ai_speed_step
    nop
    bra ai_steer_step
    lds.l @r15+, pr
.L_wpool_0603E98C:
    .2byte 0x007C
.L_wpool_0603E98E:
    .2byte 0x0054
.L_wpool_0603E990:
    .2byte 0x009C
.L_wpool_0603E992:
    .2byte 0x0000
    .balign 4
.L_pool_0603E994:
    .4byte 0xFFFFFFF0
.L_unit_vector_0603E998:
    .4byte unit_vector
.L_pool_0603E99C:
    .4byte 0x0000025E
.L_ai_spin_and_flip_step_0603E9A0:
    .4byte ai_spin_and_flip_step
