/* ground_pitch: ours, not in CCE
 * The car's pitch: from the ground 12 units ahead of it, or from its wheels where there is none. */

    .balign 4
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
    .balign 4
