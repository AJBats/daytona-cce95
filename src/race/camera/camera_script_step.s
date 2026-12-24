/* camera_script_step: CCE's 060308C0-06030A1B
 * Plays a camera script: moves the camera between keyframes (r4 = the keyframes, r5 = each step's
 * length). Starts in our code, camera_pick_script. */
    .global camera_script_step
camera_script_step:
    /* == Ultimate: camera == */
    /* The script player's first instructions go to the blend, which does them. */
    mov.l .L_pool_camera_script_blend_at, r1
    jmp @r1
    nop
    nop
    .balign 4
.L_pool_camera_script_blend_at:
    .4byte camera_pick_script  /* the camera's blend state, then script_blend */
DAT_060308CC:
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_CAMERA_06030A08, r14
    add #-0x8, r15
    mov.l r5, @r15
    mov.l @r14, r3
    mov.w @(r0, r3), r2
    shll2 r2
    shll r2
    add r2, r4
    mov.l @r4, r5
    mov.w @(4, r4), r0
    mov r0, r11
    mov.w @(6, r4), r0
    mov r0, r12
    add #0x8, r4
    mov.l @r4, r7
    mov.w @(4, r4), r0
    mov r0, r6
    mov.w @(6, r4), r0
    mov.w r0, @(4, r15)
    mov.l @r15, r4
    add #0x2, r4
    mov.l r4, @r15
    add #-0x2, r4
    sub r5, r7
    mov.l .L_pool_06030A0C, r3
    mov r7, r1
    mov.w @r4, r4
    extu.w r4, r10
    jsr @r3
    mov r10, r0
    mov.l @r14, r2
    mov #CAM_SCRIPT_TICKS, r3
    add r2, r3
    mov r6, r13
    mov.w @r3, r3
    sub r11, r13
    mul.l r3, r0
    mov.l .L_absolute_06030A10, r3
    sts macl, r0
    add r0, r5
    mov.l r5, @(CAM_OFFSET_Z, r2)
    jsr @r3
    exts.w r13, r4
    mov.l .L_pool_06030A14, r2
    cmp/gt r2, r0
    bf .L_0603092E
    neg r13, r13
.L_0603092E:
    exts.w r13, r1
    mov.l .L_pool_06030A0C, r3
    jsr @r3
    mov r10, r0
    mov #CAM_SCRIPT_TICKS, r3
    mov.l .L_CAMERA_CAR_06030A18, r13
    mov.l @r14, r2
    add r2, r3
    mov.w @r3, r3
    muls.w r3, r0
    mov #0x0, r3
    sts macl, r0
    add r0, r11
    mov.l @r13, r0
    mov.w @(CAR_PITCH, r0), r0
    cmp/gt r0, r3
    addc r3, r0
    mov.l .L_absolute_06030A10, r3
    shar r0
    add r11, r0
    mov.w r0, @(CAM_PITCH, r2)
    mov.w @(4, r15), r0
    mov r0, r11
    sub r12, r11
    jsr @r3
    exts.w r11, r4
    mov.l .L_pool_06030A14, r2
    cmp/gt r2, r0
    bf .L_0603096A
    neg r11, r11
.L_0603096A:
    exts.w r11, r1
    mov.l .L_pool_06030A0C, r3
    jsr @r3
    mov r10, r0
    mov #CAM_SCRIPT_TICKS, r3
    mov.w .L_wpool_06030A06, r1
    mov.l @r14, r2
    add r2, r3
    mov.w @r3, r3
    muls.w r3, r0
    sts macl, r0
    add r0, r12
    mov.l @r13, r0
    mov.w @(r0, r1), r0
    add #0x22, r1
    add r12, r0
    mov.w r0, @(CAM_YAW, r2)
    mov.l @r14, r3
    mov.l @r13, r0
    mov.w @(CAR_ROLL, r0), r0
    mov.w r0, @(CAM_ROLL, r3)
    mov.l @r14, r3
    mov.l @r13, r2
    mov.l @r2, r0
    mov.l r0, @r3
    mov.l @r14, r3
    mov.l @r13, r2
    mov r2, r0
    mov.l @(r0, r1), r0
    mov.l @(CAR_Y, r2), r2
    add r0, r2
    mov.l r2, @(CAM_AT_Y, r3)
    mov.l @r14, r3
    mov.l @r13, r2
    mov.l @(CAR_Z, r2), r0
    mov.l r0, @(CAM_AT_Z, r3)
    mov #CAM_SCRIPT_DONE, r0
    mov.l @r14, r3
    mov.w @(r0, r3), r2
    tst r2, r2
    bf .L_060309F4
    mov.l @r14, r3
    mov #CAM_SCRIPT_TICKS, r0
    mov.w @(r0, r3), r2
    add #0x1, r2
    mov.w r2, @(r0, r3)
    mov.l @r14, r3
    mov.w @(r0, r3), r2
    cmp/eq r10, r2
    bf .L_060309F4
    mov #0x0, r3
    mov.l @r14, r2
    mov #CAM_SCRIPT_TICKS, r0
    mov.w r3, @(r0, r2)
    mov #CAM_SCRIPT_KEY, r0
    mov.l @r14, r2
    mov.w @(r0, r2), r3
    add #0x1, r3
    mov.w r3, @(r0, r2)
    mov.l @r14, r2
    mov.w @(r0, r2), r3
    mov.l @r15, r2
    mov.w @r2, r2
    cmp/eq r2, r3
    bf .L_060309F4
    mov.l @r14, r2
    mov #0x1, r3
    mov #CAM_SCRIPT_DONE, r0
    mov.w r3, @(r0, r2)
.L_060309F4:
    add #0x8, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06030A06:
    .2byte 0x0142
    .balign 4
.L_CAMERA_06030A08:
    .4byte CAMERA
.L_pool_06030A0C:
    .4byte main_divide_long
.L_absolute_06030A10:
    .4byte absolute
.L_pool_06030A14:
    .4byte 0x00008000
.L_CAMERA_CAR_06030A18:
    .4byte CAMERA_CAR
