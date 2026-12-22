/* car_drive_tick: CCE's 0604D380-0604D57F
 * The whole driving tick, in order: input, gears, engine, grip, tyres, slide, turning, speed,
 * position. The other entries are shorter ticks for other car modes. */
    .global car_drive_tick
car_drive_tick:
    sts.l pr, @-r15
    mov.l .L_input_step_0604D3C0, r13
    jsr @r13
    nop
DAT_0604D388:
    mov.l .L_scale_controls_0604D3C4, r13
    jsr @r13
    nop
    mov.w .L_CAR_IMPACT_TICKS_0604D3BA, r1
    mov.w @(r0, r1), r2
    mov.w .L_CAR_IMPACT_TICKS_WAS_0604D3BC, r1
    mov.w r2, @(r0, r1)
    mov.l .L_kmh_and_wheel_turn_0604D3C8, r13
    jsr @r13
    nop
    mov.l .L_drive_timers_step_0604D3CC, r13
    jsr @r13
    nop
    mov.l .L_front_wheel_angle_step_0604D3D0, r13
    jsr @r13
    nop
    mov.w .L_CAR_MANUAL_0604D3BE, r1
    mov.w @(r0, r1), r2
    tst r2, r2
    bt .L_0604D3D8
    mov.l .L_gearbox_manual_0604D3D4, r13
xref_0604D3B2:
    jsr @r13
    nop
    bra .L_0604D3DE
    nop
.L_CAR_IMPACT_TICKS_0604D3BA:
    .2byte CAR_IMPACT_TICKS
.L_CAR_IMPACT_TICKS_WAS_0604D3BC:
    .2byte CAR_IMPACT_TICKS_WAS
.L_CAR_MANUAL_0604D3BE:
    .2byte CAR_MANUAL
    .balign 4
.L_input_step_0604D3C0:
    .4byte input_step
.L_scale_controls_0604D3C4:
    .4byte scale_controls
.L_kmh_and_wheel_turn_0604D3C8:
    .4byte kmh_and_wheel_turn
.L_drive_timers_step_0604D3CC:
    .4byte drive_timers_step
.L_front_wheel_angle_step_0604D3D0:
    .4byte front_wheel_angle_step
.L_gearbox_manual_0604D3D4:
    .4byte gearbox_manual
.L_0604D3D8:
    mov.l .L_gearbox_automatic_0604D418, r13
xref_0604D3DA:
    jsr @r13
    nop
.L_0604D3DE:
    mov.l .L_slip_cap_loss_step_0604D41C, r13
    jsr @r13
xref_0604D3E2:
    nop
    mov.l .L_engine_and_brake_forces_0604D420, r13
    jsr @r13
    nop
xref_0604D3EA:
    mov.l .L_roll_sines_0604D424, r13
    jsr @r13
    nop
    mov.l .L_tyre_grip_limits_0604D428, r13
xref_0604D3F2:
    jsr @r13
    nop
    mov.l .L_grip_events_0604D42C, r13
    jsr @r13
xref_0604D3FA:
    nop
    mov.l .L_tyre_forces_0604D430, r13
    jsr @r13
    nop
xref_0604D402:
    mov.w .L_CAR_CONTROLLER_0604D414, r1
    mov.w @(r0, r1), r2
    /* == Ultimate: wheel == */
    /* The core step: the pad's for every car (CCE sent type 1 to 0603631C). */
    bra .L_0604D438
    nop
xref_0604D40A:
    mov.l .L_unused_analog_slide_step_0604D434, r12
    jsr @r12
    nop
    bra .L_0604D43E
xref_0604D412:
    nop
.L_CAR_CONTROLLER_0604D414:
    .2byte CAR_CONTROLLER
.L_wpool_0604D416:
    .2byte 0x0000
    .balign 4
.L_gearbox_automatic_0604D418:
    .4byte gearbox_automatic
.L_slip_cap_loss_step_0604D41C:
    .4byte slip_cap_loss_step
.L_engine_and_brake_forces_0604D420:
    .4byte engine_and_brake_forces
.L_roll_sines_0604D424:
    .4byte roll_sines
.L_tyre_grip_limits_0604D428:
    .4byte tyre_grip_limits
.L_grip_events_0604D42C:
    .4byte grip_events
.L_tyre_forces_0604D430:
    .4byte tyre_forces
.L_unused_analog_slide_step_0604D434:
    .4byte unused_analog_slide_step
.L_0604D438:
    mov.l .L_slide_step_0604D49C, r13
    jsr @r13
    nop
.L_0604D43E:
    mov.l .L_turn_car_0604D4A0, r13
    jsr @r13
    nop
    mov.l .L_car_camera_yaw_0604D4A4, r13
    jsr @r13
    nop
    mov.l .L_speed_step_0604D4A8, r13
    jsr @r13
    nop
    mov.l .L_move_car_0604D4AC, r13
    jsr @r13
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    ldc.l @r15+, gbr
    rts
    nop
DAT_0604D46C:
    sts.l pr, @-r15
    mov.w .L_CAR_KEYS_0604D496, r13
    mov.l @(r0, r13), r13
    mov.l .L_KEYS_HELD_PTR_0604D4B0, r2
    add r13, r2
    mov.l @r2, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l .L_KEYS_GAS_0604D4B4, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_0604D4C0
    mov.l .L_CAR_GAS_PRESSED_0604D4B8, r2
    mov #0x1, r7
    mov.l r7, @(r0, r2)
    mov.w .L_CAR_THROTTLE_RAW_0604D498, r2
    mov.l .L_pool_0604D4BC, r7
    mov.l r7, @(r0, r2)
    bra .L_0604D4CC
    nop
.L_CAR_KEYS_0604D496:
    .2byte CAR_KEYS
.L_CAR_THROTTLE_RAW_0604D498:
    .2byte CAR_THROTTLE_RAW
.L_wpool_0604D49A:
    .2byte 0x0000
    .balign 4
.L_slide_step_0604D49C:
    .4byte slide_step
.L_turn_car_0604D4A0:
    .4byte turn_car
.L_car_camera_yaw_0604D4A4:
    .4byte car_camera_yaw
.L_speed_step_0604D4A8:
    .4byte speed_step
.L_move_car_0604D4AC:
    .4byte move_car
.L_KEYS_HELD_PTR_0604D4B0:
    .4byte KEYS_HELD_PTR
.L_KEYS_GAS_0604D4B4:
    .4byte KEYS_GAS
.L_CAR_GAS_PRESSED_0604D4B8:
    .4byte CAR_GAS_PRESSED
.L_pool_0604D4BC:
    .4byte 0x000000B8
.L_0604D4C0:
    mov.l .L_CAR_GAS_PRESSED_0604D5C0, r2
    mov #0x0, r7
    mov.l r7, @(r0, r2)
    mov.w .L_CAR_THROTTLE_RAW_0604D5AC, r2
    mov.l .L_pool_0604D5C4, r7
    mov.l r7, @(r0, r2)
.L_0604D4CC:
    mov.w .L_CAR_RPM_0604D5AE, r2
    mov.l .L_pool_0604D5C8, r7
    mov.l r7, @(r0, r2)
    mov.w .L_CAR_ENGINE_RPM_0604D5B0, r2
    mov.l .L_pool_0604D5C8, r7
    mov.l r7, @(r0, r2)
    mov.w .L_CAR_GEAR_0604D5B2, r2
    mov.l .L_pool_0604D5CC, r7
    mov.w r7, @(r0, r2)
    mov.w .L_CAR_GEAR_WANTED_0604D5B4, r2
    mov.l .L_pool_0604D5CC, r7
    mov.w r7, @(r0, r2)
    mov.w .L_CAR_FRONT_LIMIT_0604D5B6, r2
    mov.l .L_pool_0604D5D0, r7
    mov.l r7, @(r0, r2)
    mov.w .L_CAR_REAR_LIMIT_0604D5B8, r2
    mov.l .L_pool_0604D5D4, r7
    mov.l r7, @(r0, r2)
    mov.l .L_scale_controls_0604D5D8, r13
    jsr @r13
    nop
    mov.l .L_front_wheel_angle_step_0604D5DC, r13
    jsr @r13
    nop
    mov.l .L_engine_and_brake_forces_0604D5E0, r13
    jsr @r13
    nop
    mov.l .L_car_camera_yaw_0604D5E4, r13
    jsr @r13
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    ldc.l @r15+, gbr
    rts
    nop
.L_wpool_0604D51E:
    .2byte 0xFFFF
DAT_0604D520:
    sts.l pr, @-r15
    mov.l .L_car_camera_yaw_0604D5E4, r13
    jsr @r13
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    ldc.l @r15+, gbr
    rts
    nop
.L_wpool_0604D53E:
    .2byte 0xFFFF
DAT_0604D540:
    sts.l pr, @-r15
    mov.l .L_kmh_and_wheel_turn_0604D5E8, r13
    jsr @r13
    nop
    mov.l .L_gearbox_automatic_0604D5EC, r13
    jsr @r13
    nop
    mov.l .L_speed_step_0604D5F0, r13
    jsr @r13
    nop
    mov.l .L_move_car_0604D5F4, r13
    jsr @r13
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    ldc.l @r15+, gbr
    rts
    nop
DAT_0604D570:
    sts.l pr, @-r15
    mov.l .L_grid_input_step_0604D5F8, r13
    jsr @r13
    nop
    mov.l .L_pool_0604D5FC, r1
    jmp @r1
    nop
.L_wpool_0604D57E:
    .2byte 0xFFFF
