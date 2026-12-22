/* car_camera_yaw: CCE's 06035EE8-06035F47, rewritten
 * The yaw the camera follows (CAR_CAMERA_YAW): between the car's heading and the way it travels,
 * plus a lead from the front wheels, eased. */
    .global car_camera_yaw
car_camera_yaw:
    /* == Ultimate: camera == */
    /* CCE's target, smoothing converted to 30 Hz. r0 = car. */
    mov.l @(CAR_HEADING, r0), r3  /* heading */
    mov.l @(CAR_TRAVEL, r0), r4  /* travel */
    sub r4, r3
    exts.w r3, r3
    shar r3
    shar r3
    add r4, r3
    mov.w .L_wpool_camera_lead_field, r1
    mov.w .L_wpool_camera_yaw_field, r2
    add r0, r2
    mov.l @(r0, r1), r4
    shar r4
    shar r4
    shar r4
    shar r4
    shar r4
    add r4, r3  /* target */
    mov.l @r2, r6  /* previous */
    mov r6, r4
    mov r6, r7
    mov.w .L_wpool_camera_quarter, r8
    cmp/pz r7
    bt camera_yaw_abs
    neg r7, r7
camera_yaw_abs:
    cmp/gt r7, r8
    bt camera_yaw_step
    xor r3, r4
    cmp/pz r4
    bt camera_yaw_step
    mov #-1, r4  /* across +-0x8000: move previous by a turn */
    shll16 r4
    xor r4, r6
camera_yaw_step:
    mov.l .L_pool_camera_cce_camera_at, r1
    mov.w @r1, r1
    tst r1, r1
    bt camera_yaw_smooth
    add r6, r3  /* CCE's camera: its halfway step */
    shar r3
    rts
    mov.l r3, @r2
camera_yaw_smooth:
    sub r6, r3
    mov.w .L_wpool_camera_yaw_keep, r1
    dmuls.l r1, r3
    sts mach, r1
    sts macl, r3
    xtrct r1, r3
    add r6, r3
    rts
    mov.l r3, @r2
.L_wpool_camera_lead_field:
    .2byte CAR_WHEEL_ANGLE
.L_wpool_camera_yaw_field:
    .2byte CAR_CAMERA_YAW
.L_wpool_camera_quarter:
    .2byte 0x4000
.L_wpool_camera_yaw_keep:
    .2byte 0x5EBB  /* 1 - 0.5^(2/3) = 0.370 */
    nop  /* align */
    .balign 4
.L_pool_camera_cce_camera_at:
    .4byte .L_wpool_camera_cce_camera
    .balign 4
