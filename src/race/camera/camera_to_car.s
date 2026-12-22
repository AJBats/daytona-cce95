/* camera_to_car: CCE's 0602FFC0-0603004B
 * Puts the camera at the car, with its view's angle and distance. */
    .global camera_to_car
camera_to_car:
    mov.l .L_CAMERA_CAR_06030080, r5
    mov #CAM_VIEW, r0
    mov.l .L_CAMERA_06030070, r4
    add #-0x4, r15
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
    mov.l @r4, r3
    mov r3, r2
    mov.b @(r0, r2), r1
    extu.b r1, r1
    mov.l .L_pool_06030084, r0
    shll r1
    mov.w @(r0, r1), r2
    mov #CAM_VIEW_PITCH, r0
    mov.w r2, @(r0, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w @(CAR_YAW, r0), r0
    mov.w r0, @(CAM_YAW, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov #0x0, r2
    mov.w @(CAR_PITCH, r0), r0
    mov r3, r1
    cmp/gt r0, r2
    addc r2, r0
    shar r0
    mov #CAM_VIEW_PITCH, r2
    add r1, r2
    mov.w @r2, r2
    add r2, r0
    mov.w r0, @(CAM_PITCH, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w @(CAR_ROLL, r0), r0
    mov.w r0, @(CAM_ROLL, r3)
    mov.l @r4, r5
    mov #CAM_VIEW, r0
    mov.l @r4, r2
    mov.b @(r0, r5), r5
    mov r5, r3
    shll r5
    add r3, r5
    extu.b r5, r5
    mov.l .L_pool_06030088, r3
    shll2 r5
    add r3, r5
    mov.l r5, @r15
    mov.l @r5, r1
    mov.l r1, @(CAM_OFFSET_X, r2)
    mov.l @r4, r2
    mov.l @r15, r1
    mov.l @(4, r1), r1
    mov.l r1, @(CAM_OFFSET_Y, r2)
    mov.l @r4, r2
    mov.l @r15, r1
    mov.l @(8, r1), r1
    mov.l r1, @(CAM_OFFSET_Z, r2)
    rts
    add #0x4, r15
