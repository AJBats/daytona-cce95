/* FUN_0603C338  0x0603C338-0x0603C46B  (generated naked asm shim) */
int FUN_0603C338(void) asm {
        mov.l @r15+, r5  /* z ahead */
        mov.l .L_pool_ground_pitch_rec_at, r6
        mov #0, r0
        mov.w r0, @(16, r6)  /* surface type 0: no ground found */
        mov.w .L_wpool_ground_pitch_grid_at, r0
        mov.l @(r0, r14), r7  /* the car's grid */
        mov.l .L_pool_ground_pitch_ground, r1
        jsr @r1
        nop
        mov.l @r15+, r4
        mov.l .L_pool_ground_pitch_rec_at, r6
        mov.w @(16, r6), r0
        tst r0, r0
        bt ground_pitch_wheels
        mov.l @(12, r6), r1  /* ground ahead */
        mov.l @(4, r14), r2
        cmp/eq r1, r2
        bt ground_pitch_wheels  /* level with the car */
        mov.l @(12, r8), r2
        mov.l @(12, r9), r3
        add r3, r2
        shar r2  /* rear wheels */
        sub r1, r2
        mov r2, r4  /* rear - ahead */
        mov.l .L_pool_ground_pitch_long_base, r5
        bra ground_pitch_atan
        nop
    ground_pitch_wheels:
        mov.l .L_pool_ground_pitch_short_base, r5
    ground_pitch_atan:
        lds.l @r15+, pr
        mov.l .L_pool_ground_pitch_atan2, r0
        jmp @r0
        nop
    .L_wpool_ground_pitch_forward:
        .2byte 0x4000
    .L_wpool_ground_pitch_grid_at:
        .2byte 0x012C
    .L_pool_ground_pitch_reach:
        .4byte 0x000C0000  /* 12 */
    .L_pool_ground_pitch_long_base:
        .4byte 0x000D6666  /* 13.4: rear wheels to the ahead point */
    .L_pool_ground_pitch_short_base:
        .4byte 0x0002CCCC  /* 2.8: wheelbase */
    .L_pool_ground_pitch_sin:
        .4byte FUN_06047D20
    .L_pool_ground_pitch_cos:
        .4byte FUN_06047D3C
    .L_pool_ground_pitch_mul:
        .4byte FUN_06048180
    .L_pool_ground_pitch_ground:
        .4byte FUN_06036AA8  /* ground at (r4, r5) in grid r7, into the record at r6 */
    .L_pool_ground_pitch_atan2:
        .4byte FUN_06047E0C
    .L_pool_ground_pitch_rec_at:
        .4byte .L_pool_ground_pitch_rec
    .L_pool_ground_pitch_rec:
        .4byte 0x00000000
        .4byte 0x00000000
        .4byte 0x00000000
        .4byte 0x00000000
        .4byte 0x00000000
        /* == Ultimate: camera == */
        /* The yaw routine and the view-2 setup. */
    camera_yaw:
        mov.l @(60, r0), r3  /* heading */
        mov.l @(56, r0), r4  /* travel */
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
        .2byte 0x00AC
    .L_wpool_camera_yaw_field:
        .2byte 0x0134
    .L_wpool_camera_quarter:
        .2byte 0x4000
    .L_wpool_camera_yaw_keep:
        .2byte 0x5EBB  /* 1 - 0.5^(2/3) = 0.370 */
        nop  /* align */
    .L_pool_camera_cce_camera_at:
        .4byte .L_wpool_camera_cce_camera
        /* == Ultimate: road_direction == */
    road_direction_road:
        tst r7, r7  /* corner index x 4 */
        bf road_direction_skip  /* once a tick, at the first corner */
        sts.l pr, @-r15
        mov.l r2, @-r15
        mov.l r4, @-r15
        mov.l r5, @-r15
        mov.l r6, @-r15
        mov.l r7, @-r15
        mov r5, r14  /* car */
        mov.w .L_wpool_road_direction_line, r0
        mov.w @(r0, r14), r1
        exts.w r1, r1
        mov.w .L_wpool_road_direction_dir, r0
        mov.l r1, @(r0, r14)  /* CCE's, kept where no DUSA direction is found */
        mov.w @(14, r14), r0  /* heading */
        mov.w .L_wpool_road_direction_corner, r13
        add r0, r13
        mov.l .L_pool_road_direction_sin, r0
        jsr @r0
        mov r13, r4
        mov.l .L_pool_road_direction_reach, r4
        mov.l .L_pool_road_direction_mul, r1
        jsr @r1
        mov r0, r5
        mov.l @(8, r14), r12
        add r0, r12  /* z */
        mov.l .L_pool_road_direction_cos, r0
        jsr @r0
        mov r13, r4
        mov.l .L_pool_road_direction_reach, r4
        mov.l .L_pool_road_direction_mul, r1
        jsr @r1
        mov r0, r5
        mov.l @r14, r4
        add r0, r4  /* x */
        shll2 r4
}
