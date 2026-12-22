/* rolling_start_camera: CCE's 0603043A-06030487
 * Places the camera on the car for the rolling start, from fixed numbers. */
    .global rolling_start_camera
rolling_start_camera:
    mov #0x0, r7
    mov.l .L_pool_060304EC, r6
    mov.l .L_CAMERA_CAR_060304E0, r5
    mov.l .L_CAMERA_060304E4, r4
    mov.l @r4, r3
    mov.l @r5, r2
    mov.l @r2, r1
    mov.l r1, @r3
    mov.l @r4, r3
    mov.l @r5, r2
    mov.l @(CAR_Y, r2), r1
    mov.l r1, @(CAM_AT_Y, r3)
    mov.l @r4, r3
    mov.l @r5, r2
    mov.l @(CAR_Z, r2), r1
    mov.l r1, @(CAM_AT_Z, r3)
    mov #CAR_YAW, r1
    mov.l @r4, r3
    mov.l r7, @(CAM_OFFSET_X, r3)
    mov.l @r4, r2
    /* == Ultimate: camera == */
    /* The rolling start's camera takes its offset y from the reset's literal, */
    /* which the setup has just set to the race's chase y, as the standing starts' */
    /* camera has it from the view table, so every race's first script starts at */
    /* the view's y (the blend takes CCE's shots to CCE's y from there). */
    mov.l .L_pool_06030788, r3  /* mov.l @(06030788),r3 */
    mov.l r3, @(CAM_OFFSET_Y, r2)
    mov.l @r4, r2
    mov.l @r6, r3
    mov.l r3, @(CAM_OFFSET_Z, r2)
    mov.l @r4, r2
    mov.w @(4, r6), r0
    mov.w r0, @(CAM_PITCH, r2)
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w @(r0, r1), r2
    mov.w @(6, r6), r0
    add r2, r0
    mov.w r0, @(CAM_YAW, r3)
    mov r7, r0
    mov.l @r4, r3
    mov.w r0, @(CAM_ROLL, r3)
    bra camera_script_reset
    nop
