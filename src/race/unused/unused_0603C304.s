/* unused_0603C304: CCE's 0603C304-0603C337
 * A CCE function nothing runs; its space holds our code: the ground's pitch. */
    .global unused_0603C304
unused_0603C304:
    /* == Ultimate: ground_pitch == */
    /* In: r4 = rear - front wheels, r8/r9 = rear probe records (height at +12), */
    /* r14 = car, car +0x04 = new ride height. Tail-calls the atan (06047E0C) */
    /* with r4 = drop and r5 = baseline, as the original call did. */
ground_pitch_pitch:
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.w @(CAR_YAW, r14), r0  /* heading */
    mov.w .L_wpool_ground_pitch_forward, r4
    add r0, r4
    mov.l r4, @-r15
    mov.l .L_pool_ground_pitch_sin, r0
    jsr @r0
    nop
    mov.l .L_pool_ground_pitch_reach, r4
    mov.l .L_pool_ground_pitch_mul, r1
    jsr @r1
    mov r0, r5
    mov.l @(CAR_Z, r14), r5
    add r0, r5  /* z ahead */
    mov.l @r15, r4
    mov.l r5, @r15
    mov.l .L_pool_ground_pitch_cos, r0
    jsr @r0
    nop
    mov.l .L_pool_ground_pitch_reach, r4
    mov.l .L_pool_ground_pitch_mul, r1
    jsr @r1
    mov r0, r5
    mov.l @r14, r4
    add r0, r4  /* x ahead */

/* unused_0603C338 (CCE's 0603C338-0603C46B). The code above runs straight on into it
 * Part of the same unused CCE code; its space holds the camera's yaw and the road's direction. */
    .global unused_0603C338
unused_0603C338:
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
    mov.l @(CAR_Y, r14), r2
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
    .balign 4
.L_pool_ground_pitch_reach:
    .4byte 0x000C0000  /* 12 */
.L_pool_ground_pitch_long_base:
    .4byte 0x000D6666  /* 13.4: rear wheels to the ahead point */
.L_pool_ground_pitch_short_base:
    .4byte 0x0002CCCC  /* 2.8: wheelbase */
.L_pool_ground_pitch_sin:
    .4byte sine
.L_pool_ground_pitch_cos:
    .4byte cosine
.L_pool_ground_pitch_mul:
    .4byte multiply_fixed
.L_pool_ground_pitch_ground:
    .4byte ground_at  /* ground at (r4, r5) in grid r7, into the record at r6 */
.L_pool_ground_pitch_atan2:
    .4byte atan2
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
    mov.w @(CAR_YAW, r14), r0  /* heading */
    mov.w .L_wpool_road_direction_corner, r13
    add r0, r13
    mov.l .L_pool_road_direction_sin, r0
    jsr @r0
    mov r13, r4
    mov.l .L_pool_road_direction_reach, r4
    mov.l .L_pool_road_direction_mul, r1
    jsr @r1
    mov r0, r5
    mov.l @(CAR_Z, r14), r12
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

/* unused_0603C46C (CCE's 0603C46C-0603C5CB). The code above runs straight on into it
 * Part of the same unused CCE code; its space holds the slide's rotation limit and the window
 * reflection. */
    .global unused_0603C46C
unused_0603C46C:
    shll2 r4
    mov r12, r5
    shll2 r5
    shll2 r5
    mov.l .L_pool_road_direction_find, r1
    mov.w .L_wpool_road_direction_grid, r0
    jsr @r1  /* r0 -1 and r6 = the polygon if one holds the point */
    mov.l @(r0, r14), r7  /* the car's grid */
    tst r0, r0
    bt road_direction_done
    mov.w @(2, r6), r0  /* flags, low word */
    tst #2, r0
    bt road_direction_done
    mov #-4, r1
    and r1, r0
    exts.w r0, r1
    mov.w .L_wpool_road_direction_dir, r0
    mov.l r1, @(r0, r14)
road_direction_done:
    mov.l @r15+, r7
    mov.l @r15+, r6
    mov.l @r15+, r5
    mov.l @r15+, r4
    mov.l @r15+, r2
    lds.l @r15+, pr
road_direction_skip:
    rts
    nop
    /* == Ultimate: rotation_clamp == */
rotation_clamp_clamp:  /* r6 = rear rotation term, r5 = slip angle */
    mov #3, r4
    muls.w r4, r6
    neg r5, r5
    sts macl, r6  /* r6 = 3 x rotation */
    mov.w .L_wpool_rotation_clamp_third, r1
    cmp/pz r5
    bf rotation_clamp_negative
    muls.w r1, r5  /* r5 = -slip x 2/3 as r5 - floor(r5 / 3): */
    sts macl, r1  /* rounded away from 0, so a slip of one unit */
    shlr16 r1  /* still straightens */
    sub r1, r5
    cmp/gt r5, r6
    bf rotation_clamp_done
    rts
    mov r5, r6
rotation_clamp_negative:
    neg r5, r5
    muls.w r1, r5
    sts macl, r1
    shlr16 r1
    sub r1, r5
    neg r5, r5
    neg r6, r6
    cmp/gt r6, r5
    bf rotation_clamp_done
    mov r5, r6
rotation_clamp_done:
    rts
    nop
.L_wpool_rotation_clamp_third:
    .2byte 0x5556  /* 65536 / 3 rounded up: exact floor(x / 3) for x < 32768 */
    /* == Ultimate: reflection == */
reflection_reflect:
    mov.l .L_pool_reflection_p1_at, r7
    mov.l .L_pool_reflection_state_at, r5
    mov.l @(CAR_KMH, r7), r1  /* km/h */
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    add #1, r1
    add r1, r1
    mov.l @r5, r2
    add r1, r2
    mov.w .L_wpool_reflection_v_wrap, r6
    cmp/hi r6, r2
    bf reflection_v_ok
    sub r6, r2
reflection_v_ok:
    mov.l r2, @r5  /* V3 */
    mov.l @(CAR_HEADING, r7), r1  /* heading */
    mov.l @(8, r5), r3
    mov.l r1, @(8, r5)
    sub r1, r3
    exts.w r3, r3  /* previous - heading */
    mov.l @(4, r5), r4
    cmp/pl r3
    bf reflection_h_not_up
    bra reflection_h_wrap
    add #4, r4
reflection_h_not_up:
    cmp/pz r3
    bt reflection_h_wrap
    add #-4, r4
reflection_h_wrap:
    add r6, r6  /* 480 */
    cmp/hi r6, r4
    bf reflection_h_ok
    mov #0, r4
reflection_h_ok:
    mov.l r4, @(4, r5)  /* H3 */
    mov.w .L_wpool_reflection_twelfth, r1
    muls.w r1, r2
    sts macl, r2
    add r1, r1  /* a sixth: floor(x / 6) for these x as well */
    muls.w r1, r4
    shlr16 r2  /* V3 / 12 */
    sts macl, r4
    shlr16 r4  /* H3 / 6 */
    mov r2, r1
    shll2 r2
    add r1, r2
    shll2 r2
    shll2 r2  /* x 80 */
    add r4, r2  /* strip offset */
    mov.w .L_wpool_reflection_size, r6
    cmp/hs r6, r2
    bf reflection_in_strip
    sub r6, r2
reflection_in_strip:
    mov.l .L_pool_reflection_model_at, r1
    mov.l @r1, r1
    tst r1, r1
    bt reflection_out
    mov.w .L_wpool_reflection_strip_off, r3
    add r1, r3
    add r2, r3  /* source */
    mov.w .L_wpool_reflection_srca_off, r0
    mov.w @(r0, r1), r4
    extu.w r4, r4
    shll2 r4
    shll r4
    mov.l .L_pool_reflection_vram, r1
    add r1, r4  /* window texture */
    mov.l .L_pool_reflection_block_at, r1
    mov.b @r1, r0
    cmp/eq #0x52, r0
    bf reflection_copy  /* no race block: copied now */
    mov.l r3, @(16, r1)  /* slot 0: the source, */
    mov.l r4, @(20, r1)  /* the window, */
    rts
    mov.l r6, @(24, r1)  /* 1600 bytes (last: the slot is whole once it counts) */
reflection_copy:
    mov.l .L_pool_reflection_win_copy_at, r0
    jmp @r0  /* r3 source, r4 window, r6 bytes */
    nop
reflection_out:
    rts
    nop
.L_wpool_reflection_v_wrap:
    .2byte 0x00F0
.L_wpool_reflection_twelfth:
    .2byte 0x1556  /* 65536 / 12 rounded up: floor(x / 12) for these x */
.L_wpool_reflection_strip_off:
    .2byte 0x156C
.L_wpool_reflection_srca_off:
    .2byte 0x018C  /* texture table +8 + 48 x 8, entry +4 */
.L_wpool_reflection_size:
    .2byte 0x0640  /* 80 x 40, 4bpp */
    nop  /* align */
    .balign 4
.L_pool_reflection_p1_at:
    .4byte CARS
.L_pool_reflection_state_at:
    .4byte .L_pool_reflection_state
.L_pool_reflection_model_at:
    .4byte 0x0605666C  /* PLCAR09.MDL as loaded */
.L_pool_reflection_vram:
    .4byte 0x25C00000  /* VDP1 VRAM */
.L_pool_reflection_block_at:
    .4byte 0x06018700  /* src/race_block.s */
.L_pool_reflection_win_copy_at:
    .4byte reflection_win_copy
    /* == Ultimate: road_direction == */
.L_wpool_road_direction_line:
    .2byte CAR_BLOCK_DIR
.L_wpool_road_direction_dir:
    .2byte CAR_ROAD_DIR
.L_wpool_road_direction_corner:
    .2byte 0x2CC0  /* atan(0.92 / 1.8) right of straight ahead (0x4000) */
.L_wpool_road_direction_grid:
    .2byte 0x012C
    .balign 4
.L_pool_road_direction_reach:
    .4byte 0x0002057D  /* 2.0214 = |(0.92, 1.8)| */
.L_pool_road_direction_sin:
    .4byte sine
.L_pool_road_direction_cos:
    .4byte cosine
.L_pool_road_direction_mul:
    .4byte multiply_fixed
.L_pool_road_direction_find:
    .4byte ground_find  /* r4, r5 = x, z << 4, r7 = grid */
    /* == Ultimate: steer_hold == */
.L_pool_steer_hold_slots:
    .4byte 0x00000000
    .4byte 0x00000000
    .4byte 0x00000000
    .4byte 0x00000000
.L_pool_0603C5C8:
    .4byte 0x060070BE
