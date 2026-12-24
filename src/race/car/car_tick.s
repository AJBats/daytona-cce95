/* car_tick: CCE's 060352E8-0603549F
 * A car's physics tick: r4 = the car. Jumps by the car's mode (CAR_MODE) through the table below;
 * mode 0 is the setup, which copies the per-car handling numbers in and goes on to the drive
 * tick. */
    .global car_tick
car_tick:
    stc.l gbr, @-r15
    mov r4, r0
    ldc r0, gbr
    mov.l r8, @-r15
    mov.l r9, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    mov r0, r14
    mov.w .L_CAR_MODE_0603530E, r1
    mov.l @(r0, r1), r2
    mov.l .L_pool_06035310, r3
    shll2 r2
    add r2, r3
    mov.l @r3, r3
    jmp @r3
    nop
.L_CAR_MODE_0603530E:
    .2byte CAR_MODE
    .balign 4
.L_pool_06035310:
    .4byte DAT_06035314
.L_pool_06035314:
DAT_06035314:
    .4byte DAT_0603533C
.L_car_drive_tick_06035318:
    .4byte car_drive_tick
.L_pool_0603531C:
    .4byte DAT_0604D46C
.L_pool_06035320:
    .4byte DAT_0604D520
.L_pool_06035324:
    .4byte DAT_0604D540
.L_pool_06035328:
    .4byte DAT_0604D540
.L_pool_0603532C:
    .4byte DAT_0604D46C
.L_pool_06035330:
    .4byte DAT_0604D46C
.L_pool_06035334:
    .4byte DAT_0604D46C
.L_pool_06035338:
    .4byte DAT_0604D570
DAT_0603533C:
    mov r14, r0
    mov.w .L_CAR_MODE_06035350, r1
    mov.l @(r0, r1), r2
    mov.l .L_COURSE_06035354, r3
    mov.b @r3, r3
    tst r3, r3
    bt .L_06035358
    add #0x1, r2
    bra .L_0603535A
    nop
.L_CAR_MODE_06035350:
    .2byte CAR_MODE
.L_wpool_06035352:
    .2byte 0x0000
    .balign 4
.L_COURSE_06035354:
    .4byte COURSE
.L_06035358:
    add #0x1, r2
.L_0603535A:
    mov.l r2, @(r0, r1)
    mov.w .L_CAR_REAR_SLIP_0603543E, r2
    mov #0x0, r3
    mov.l r3, @(r0, r2)
    mov.w .L_CAR_FRONT_GRIP_06035440, r1
    mov #0x1, r3
    mov.w .L_CAR_REAR_GRIP_06035442, r2
    shll16 r3
    mov.l r3, @(r0, r1)
    mov.l r3, @(r0, r2)
    mov.w .L_CAR_MOVE_SCALE_06035444, r2
    mov.l r3, @(r0, r2)
    mov.w .L_CAR_SURFACE_1_06035446, r1
    mov #0x1, r3
    add r0, r1
    mov.l r3, @r1
    mov.l r3, @(4, r1)
    mov.l r3, @(8, r1)
    mov.l r3, @(12, r1)
    mov.w .L_CAR_TYPE_06035448, r2
    mov.w @(r0, r2), r2
    mov.l .L_pool_06035464, r1
    add r2, r1
    mov.b @r1, r3
    mov.w .L_CAR_WALL_KIND_0603544A, r1
    mov.b r3, @(r0, r1)
    mov.l .L_pool_06035468, r1
    add r2, r1
    mov.b @r1, r3
    mov.w .L_CAR_GRASS_KIND_0603544C, r1
    mov.b r3, @(r0, r1)
    mov.l .L_pool_0603546C, r1
    add r2, r1
    mov.b @r1, r3
    mov.w .L_CAR_ACCEL_KIND_0603544E, r1
    mov.b r3, @(r0, r1)
    mov.l .L_pool_06035470, r1
    add r2, r1
    mov.b @r1, r3
    mov.w .L_CAR_NO_LOW_SPIN_06035450, r1
    mov.b r3, @(r0, r1)
    mov.l .L_pool_06035474, r1
    add r2, r1
    mov.b @r1, r3
    mov.w .L_CAR_SLIDE_KIND_06035452, r1
    mov.b r3, @(r0, r1)
    mov.l .L_pool_06035478, r1
    mov.w .L_wpool_06035454, r3
    shll r2
    add r2, r1
    add r0, r3
    mov.b @r1+, r4
    mov.b r4, @r3
    mov.b @r1, r4
    add #0x1, r3
    mov.b r4, @r3
    mov.w .L_CAR_MANUAL_06035456, r1
    mov.w @(r0, r1), r4
    tst r4, r4
    mov.l .L_tuning_torque_curves_automatic_0603547C, r1
    bt .L_060353D6
    mov.l .L_tuning_torque_curves_manual_06035480, r1
.L_060353D6:
    mov.w .L_CAR_TORQUE_CURVE_06035458, r3
    shll r2
    add r2, r1
    mov.l @r1, r1
    mov.l r1, @(r0, r3)
    mov.l .L_pool_06035484, r1
    mov.w .L_CAR_SNAP_LIMIT_0603545A, r3
    add r2, r1
    mov.l @r1, r1
    mov.l r1, @(r0, r3)
    /* == Ultimate: steering_choice == */
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.l .L_steering_choice_steer_model_at, r1
    jsr @r1  /* the steering the car gets, in place of the type's load */
    nop
    lds.l @r15+, pr
    mov r0, r4
    mov.l @r15+, r0
    /* == Ultimate: wheel == */
    /* Gains: the wheel's own table (car init 060353EA). CCE kept DUSA's branch */
    /* on the type but pointed both ways at the pad's table, and the 3D pad */
    /* (type 2) took that way too: now only the wheel's steering does (r4 = */
    /* steer_model, steering_choice). */
    dt r4  /* was tst: the wheel's steering only */
    mov.l .L_pool_06035488, r1
    /* == Ultimate: wheel == */
    bf .L_060353F6
    mov.l .L_pool_0603548C, r1
.L_060353F6:
    mov.w .L_CAR_FRONT_GAIN_0603545E, r3
    add r2, r1
    add r0, r3
    mov.w @r1+, r4
    mov.w r4, @r3
    mov.w @r1, r4
    add #0x2, r3
    mov.w r4, @r3
    mov.l .L_pool_06035490, r1
    mov.w .L_CAR_FRONT_MASS_06035460, r3
    shll r2
    add r2, r1
    mov.l @r1+, r4
    mov.l r4, @(r0, r3)
    mov.l @r1, r4
    add #0x4, r3
    mov.l r4, @(r0, r3)
    mov.l r0, @-r15
    mov.l .L_pool_06035494, r1
    add r2, r1
    mov.w @r1+, r0
    mov.w r0, @(CAR_SPIN_THRESHOLDS, gbr)
    mov.w @r1+, r0
    mov.w r0, @(436, gbr)
    mov.w @r1+, r0
    mov.w r0, @(438, gbr)
    mov.w @r1, r0
    mov.w r0, @(440, gbr)
    mov.l @r15+, r0
    sts.l pr, @-r15
    mov.l .L_grid_input_step_06035498, r13
    jsr @r13
    nop
    mov.l .L_pool_0603549C, r1
    jmp @r1
    nop
.L_CAR_REAR_SLIP_0603543E:
    .2byte CAR_REAR_SLIP
.L_CAR_FRONT_GRIP_06035440:
    .2byte CAR_FRONT_GRIP
.L_CAR_REAR_GRIP_06035442:
    .2byte CAR_REAR_GRIP
.L_CAR_MOVE_SCALE_06035444:
    .2byte CAR_MOVE_SCALE
.L_CAR_SURFACE_1_06035446:
    .2byte CAR_SURFACE_1
.L_CAR_TYPE_06035448:
    .2byte CAR_TYPE
.L_CAR_WALL_KIND_0603544A:
    .2byte CAR_WALL_KIND
.L_CAR_GRASS_KIND_0603544C:
    .2byte CAR_GRASS_KIND
.L_CAR_ACCEL_KIND_0603544E:
    .2byte CAR_ACCEL_KIND
.L_CAR_NO_LOW_SPIN_06035450:
    .2byte CAR_NO_LOW_SPIN
.L_CAR_SLIDE_KIND_06035452:
    .2byte CAR_SLIDE_KIND
.L_wpool_06035454:
    .2byte 0x01BE
.L_CAR_MANUAL_06035456:
    .2byte CAR_MANUAL
.L_CAR_TORQUE_CURVE_06035458:
    .2byte CAR_TORQUE_CURVE
.L_CAR_SNAP_LIMIT_0603545A:
    .2byte CAR_SNAP_LIMIT
.L_wpool_0603545C:
    .2byte 0x016A
.L_CAR_FRONT_GAIN_0603545E:
    .2byte CAR_FRONT_GAIN
.L_CAR_FRONT_MASS_06035460:
    .2byte CAR_FRONT_MASS
.L_wpool_06035462:
    .2byte 0x0000
    .balign 4
.L_steering_choice_steer_model_at:
    .4byte steering_choice_steer_model
.L_pool_06035464:
    .4byte DAT_0604D220
.L_pool_06035468:
    .4byte DAT_0604D22E
.L_pool_0603546C:
    .4byte DAT_0604D23C
.L_pool_06035470:
    .4byte DAT_0604D24A
.L_pool_06035474:
    .4byte DAT_0604D258
.L_pool_06035478:
    .4byte DAT_0604D204
.L_tuning_torque_curves_automatic_0603547C:
    .4byte tuning_torque_curves_automatic
.L_tuning_torque_curves_manual_06035480:
    .4byte tuning_torque_curves_manual
.L_pool_06035484:
    .4byte DAT_0604D268
.L_pool_06035488:
    .4byte DAT_0604D1CC
.L_pool_0603548C:
    /* == Ultimate: wheel == */
    .4byte .L_wpool_wheel_wheel_gains
.L_pool_06035490:
    .4byte DAT_0604D2A0
.L_pool_06035494:
    .4byte DAT_0604D310
.L_grid_input_step_06035498:
    .4byte grid_input_step
.L_pool_0603549C:
    .4byte DAT_0604D388
