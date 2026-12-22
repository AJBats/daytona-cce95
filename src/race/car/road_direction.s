/* road_direction: ours, not in CCE
 * The road's direction for a car (CAR_ROAD_DIR), from the ground's polygon under a point at its
 * front right. */

    .balign 4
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
    .balign 4
