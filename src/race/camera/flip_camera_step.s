/* flip_camera_step: CCE's 06030520-06030729
 * The camera while the car flips: turns round it and moves away and back. */
    .global flip_camera_step
flip_camera_step:
    mov.l r14, @-r15
    add #-0x8, r15
    mov.l .L_CAMERA_CAR_06030664, r5
    mov #0x1, r14
    mov.l .L_pool_0603066C, r7
    mov.l .L_CAMERA_06030668, r4
    mov.l @r5, r2
    mov.l @r4, r3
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
    mov.l @r4, r0
    mov #0x42, r1
    mov.w @(r0, r1), r0
    cmp/eq #0x0, r0
    bt/s .L_06030560
    mov #0x0, r6
    cmp/eq #0x1, r0
    bt .L_06030606
    cmp/eq #0x2, r0
    bf .L_0603055C
    bra .L_060306BC
    nop
.L_0603055C:
    bra .L_06030724
    nop
.L_06030560:
    mov.l @r4, r3
    mov #CAM_VIEW, r0
    mov r3, r2
    mov.b @(r0, r2), r0
    mov #0x48, r2
    add r3, r2
    mov.b r0, @r2
    mov #0x2, r2
    mov.l @r4, r3
    mov #CAM_VIEW, r0
    mov.b r2, @(r0, r3)
    mov #0x30, r0
    mov.l @r4, r3
    mov #CAM_VIEW, r2
    mov.b r6, @(r0, r3)
    mov #0x31, r0
    mov.l @r4, r3
    mov.b r14, @(r0, r3)
    mov.l @r4, r0
    mov.b @(r0, r2), r0
    mov r0, r3
    shll r0
    add r3, r0
    mov.b r0, @(4, r15)
    mov.l @r4, r1
    mov.b @(4, r15), r0
    mov.l .L_pool_06030670, r3
    extu.b r0, r0
    shll2 r0
    add r3, r0
    mov.l r0, @r15
    mov.l @r0, r2
    mov.l r2, @(CAM_OFFSET_X, r1)
    mov #CAM_VIEW, r0
    mov.l @r4, r1
    mov.l @r15, r2
    mov.l @(4, r2), r2
    mov.l r2, @(CAM_OFFSET_Y, r1)
    mov.l @r4, r1
    mov.l .L_pool_06030674, r2
    mov.l r2, @(CAM_OFFSET_Z, r1)
    mov.l @r4, r1
    mov r1, r2
    mov.b @(r0, r2), r0
    mov.l .L_pool_06030678, r2
    extu.b r0, r0
    shll r0
    mov.w @(r0, r2), r2
    mov #CAM_VIEW_PITCH, r0
    mov.w r2, @(r0, r1)
    mov.l @r4, r1
    mov #CAM_VIEW_PITCH, r2
    mov r1, r0
    mov.w @(r0, r2), r0
    mov.w r0, @(CAM_PITCH, r1)
    mov.l @r4, r1
    mov.l @r5, r0
    mov.l @(CAR_HEADING, r0), r0
    mov.w r0, @(CAM_YAW, r1)
    mov.l @r4, r1
    mov.l @r5, r0
    mov.w @(CAR_ROLL, r0), r0
    mov.w r0, @(CAM_ROLL, r1)
    mov #0x46, r0
    mov.l @r4, r1
    mov.w r6, @(r0, r1)
    mov.l @r4, r3
    mov #0x44, r0
    mov.w r6, @(r0, r3)
    mov #0x49, r0
    mov.l @r4, r3
    mov.b r6, @(r0, r3)
    mov.l .L_CURRENT_PLAYER_0603067C, r3
    mov.b @r3, r0
    extu.b r0, r0
    mov.b r6, @(r0, r7)
    mov.l @r4, r1
    mov #0x42, r0
    mov.w @(r0, r1), r2
    add #0x1, r2
    mov.w r2, @(r0, r1)
    bra .L_06030724
    nop
.L_06030606:
    mov #0x46, r0
    mov.w .L_wpool_0603065E, r2
    mov.l @r4, r3
    mov.w @(r0, r3), r1
    add r2, r1
    mov.w r1, @(r0, r3)
    mov #CAM_VIEW_PITCH, r2
    mov.l @r4, r3
    mov #0x0, r1
    mov.l @r5, r0
    mov.w @(CAR_PITCH, r0), r0
    cmp/gt r0, r1
    addc r1, r0
    shar r0
    mov r3, r1
    add r1, r2
    mov.w @r2, r1
    add r1, r0
    mov #0x46, r1
    mov.w r0, @(CAM_PITCH, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov r3, r2
    mov.w @(CAR_YAW, r0), r0
    add r2, r1
    mov.w @r1, r2
    add r2, r0
    mov.w r0, @(CAM_YAW, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w @(CAR_ROLL, r0), r0
    mov.w r0, @(CAM_ROLL, r3)
    mov #0x49, r0
    mov.l @r4, r3
    mov.b @(r0, r3), r0
    tst r0, r0
    bt .L_06030680
    mov.l @r4, r2
    mov.w .L_wpool_06030660, r3
    mov.l @(CAM_OFFSET_Z, r2), r1
    sub r3, r1
    mov.l r1, @(CAM_OFFSET_Z, r2)
    bra .L_0603069A
    nop
.L_wpool_0603065E:
    .2byte 0x0666
.L_wpool_06030660:
    .2byte 0x3333
.L_wpool_06030662:
    .2byte 0xFFFF
    .balign 4
.L_CAMERA_CAR_06030664:
    .4byte CAMERA_CAR
.L_CAMERA_06030668:
    .4byte CAMERA
.L_pool_0603066C:
    .4byte STEERING_ALLOWED
.L_pool_06030670:
    .4byte DAT_0604F0A0
.L_pool_06030674:
    .4byte 0x00050000
.L_pool_06030678:
    .4byte DAT_0604F0D0
.L_CURRENT_PLAYER_0603067C:
    .4byte CURRENT_PLAYER
.L_06030680:
    mov.l @r4, r0
    mov.w .L_wpool_06030774, r3
    mov.l @(CAM_OFFSET_Z, r0), r2
    add r3, r2
    mov.l r2, @(CAM_OFFSET_Z, r0)
    mov.l @r4, r1
    mov.l .L_pool_06030778, r2
    mov.l @(CAM_OFFSET_Z, r1), r0
    cmp/gt r2, r0
    bf .L_0603069A
    mov.l @r4, r1
    mov #0x49, r0
    mov.b r14, @(r0, r1)
.L_0603069A:
    mov #0x44, r0
    mov.l @r4, r3
    mov #0x44, r1
    mov.w @(r0, r3), r2
    add #0x1, r2
    mov.w r2, @(r0, r3)
    mov.l @r4, r0
    mov.w @(r0, r1), r0
    cmp/eq #0x28, r0
    bf .L_06030724
    mov #0x42, r0
    mov.l @r4, r2
    mov.w @(r0, r2), r3
    add #0x1, r3
    mov.w r3, @(r0, r2)
    bra .L_06030724
    nop
.L_060306BC:
    mov.l @r4, r1
    add #CAM_PITCH, r1
    mov.l @r5, r3
    mov.w @(CAR_PITCH, r3), r0
    mov.l @r4, r2
    mov #0x0, r3
    cmp/gt r0, r3
    addc r3, r0
    shar r0
    mov #CAM_VIEW_PITCH, r3
    add r2, r3
    mov.w @r3, r3
    mov.l .L_pool_0603077C, r2
    add r3, r0
    mov.w r0, @r1
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w .L_wpool_06030776, r1
    mov.w @(r0, r1), r0
    mov.w r0, @(CAM_YAW, r3)
    mov.l @r4, r3
    mov.l @r5, r0
    mov.w @(CAR_ROLL, r0), r0
    mov.w r0, @(CAM_ROLL, r3)
    mov.l @r4, r3
    mov.l @r2, r0
    mov.l r0, @(CAM_OFFSET_Z, r3)
    mov #0x48, r3
    mov.l @r4, r0
    mov.b @(r0, r3), r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt .L_0603071C
    mov #0x48, r2
    mov.l @r4, r0
    mov r0, r1
    add r1, r2
    mov.b @r2, r1
    mov #CAM_VIEW_WANTED, r2
    add r0, r2
    mov.b r1, @r2
    mov #CAM_CHANGING, r2
    mov.l @r4, r0
    add r0, r2
    mov.b r14, @r2
    mov #CAM_CHANGE_TICKS, r0
    mov.l @r4, r1
    mov.b r6, @(r0, r1)
.L_0603071C:
    mov.l .L_CURRENT_PLAYER_06030780, r3
    mov.b @r3, r0
    extu.b r0, r0
    mov.b r14, @(r0, r7)
.L_06030724:
    add #0x8, r15
    rts
    mov.l @r15+, r14
