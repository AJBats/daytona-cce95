/* pit_stop_reset: CCE's 0603A546-0603A613
 * Clears a stopped car's slip, impacts, pedals and the like, and starts the camera's turn round
 * it. */
    .global pit_stop_reset
pit_stop_reset:
    mov #0x38, r5
    mov.l r14, @-r15
    mov r4, r14
    mov.w .L_CAR_SLIP_CAP_LOSS_0603A5EC, r0
    mov #0x0, r4
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r4, @(r0, r14)
    add #-0x10, r0
    mov.l r4, @(r0, r14)
    mov r4, r0
    mov.w r0, @(CAR_WHEEL_STEER, r14)
    mov.w .L_CAR_REAR_SIDE_FORCE_0603A5EE, r0
    mov.l r4, @(r0, r14)
    mov #CAR_FRONT_SLIP, r0
    mov.l r4, @(r0, r14)
    mov #CAR_REAR_SLIP, r0
    mov.l r4, @(r0, r14)
    mov.w .L_CAR_IMPACT_TICKS_0603A5F0, r0
    mov.w r4, @(r0, r14)
    add #0x20, r0
    mov.w r4, @(r0, r14)
    mov r5, r0
    add #0x50, r0
    mov.l r5, @(r0, r14)
    add #0x10, r0
    mov.l r5, @(r0, r14)
    mov #CAR_STEER_RAW, r0
    mov.l r4, @(r0, r14)
    mov #CAR_STEER, r0
    mov.l r4, @(r0, r14)
    mov.l .L_pool_0603A604, r3
    add #0x8, r0
    mov.l r4, @(r0, r14)
    add #0x10, r0
    mov.l r4, @(r0, r14)
    mov.w .L_CAR_LEFT_PRESSED_0603A5F2, r0
    mov.l r4, @(r0, r14)
    add #0x4, r0
    mov.l r4, @(r0, r14)
    add #0x5A, r0
    mov.w r4, @(r0, r14)
    add #0x2, r0
    mov.w r4, @(r0, r14)
    add #0x24, r0
    mov.w r4, @(r0, r14)
    add #0x2, r0
    mov.w r4, @(r0, r14)
    add #0x2, r0
    mov.w r4, @(r0, r14)
    add #0x2, r0
    mov.w r4, @(r0, r14)
    mov.w .L_CAR_WHEELSPIN_RPM_0603A5F4, r0
    mov.l r4, @(r0, r14)
    mov.w .L_CAR_MOVE_SCALE_0603A5F6, r0
    mov.l r3, @(r0, r14)
    add #0x6B, r0
    mov.b @(r0, r14), r2
    tst r2, r2
    bt .L_0603A5D0
    mov #0x0, r5
    mov.l .L_car_sound_stop_0603A608, r3
    mov.w .L_wpool_0603A5F8, r0
    mov.b @(r0, r14), r6
    jsr @r3
    mov r14, r4
    mov #0x0, r2
    mov.w .L_wpool_0603A5F8, r0
    mov.b r2, @(r0, r14)
.L_0603A5D0:
    mov.l r14, @r15
    mov.l .L_pit_camera_task_0603A60C, r4
    mov.l .L_pool_0603A610, r3
    jsr @r3
    nop
    mov r0, r4
    mov.l @r15, r2
    mov.l r2, @(16, r4)
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_CAR_MODE_STEP_0603A5E8:
    .2byte CAR_MODE_STEP
.L_CAR_CAMERA_YAW_0603A5EA:
    .2byte CAR_CAMERA_YAW
.L_CAR_SLIP_CAP_LOSS_0603A5EC:
    .2byte CAR_SLIP_CAP_LOSS
.L_CAR_REAR_SIDE_FORCE_0603A5EE:
    .2byte CAR_REAR_SIDE_FORCE
.L_CAR_IMPACT_TICKS_0603A5F0:
    .2byte CAR_IMPACT_TICKS
.L_CAR_LEFT_PRESSED_0603A5F2:
    .2byte CAR_LEFT_PRESSED
.L_CAR_WHEELSPIN_RPM_0603A5F4:
    .2byte CAR_WHEELSPIN_RPM
.L_CAR_MOVE_SCALE_0603A5F6:
    .2byte CAR_MOVE_SCALE
.L_wpool_0603A5F8:
    .2byte 0x01C3
.L_wpool_0603A5FA:
    .2byte 0xFFFF
    .balign 4
.L_car_sound_0603A5FC:
    .4byte car_sound
.L_jack_step_0603A600:
    .4byte jack_step
.L_pool_0603A604:
    .4byte 0x00010000
.L_car_sound_stop_0603A608:
    .4byte car_sound_stop
.L_pit_camera_task_0603A60C:
    .4byte pit_camera_task
.L_pool_0603A610:
    .4byte main_task_add
