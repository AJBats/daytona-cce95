/* push_out_of_wall: CCE's 06037B98-06037BF7
 * Moves the car out of a wall it is in, by the depth and a little more the faster it goes. */
    .global push_out_of_wall
push_out_of_wall:
    sts.l pr, @-r15
    mov.l r11, @-r15
    mov.l .L_CAR_MOVED_BY_WALL_06037CBC, r0
    mov.l .L_pool_06037CC0, r5
    mov.b r5, @(r0, r14)
    mov.l @(12, r2), r8
    mov.w .L_CAR_KMH_06037CA0, r0
    mov.l @(r0, r14), r4
    shll8 r4
    add r4, r8
    mov.l @(8, r2), r4
    mov.l @(0, r2), r5
    mov.l .L_atan2_06037CC4, r13
    jsr @r13
    nop
    exts.w r0, r0
    mov r0, r9
    mov r0, r4
    mov.l .L_sine_06037CC8, r13
    jsr @r13
    nop
    mov r0, r10
    mov r9, r4
    mov.l .L_cosine_06037CCC, r13
    jsr @r13
    nop
    mov r0, r11
    mov r8, r4
    mov r10, r5
    mov.l .L_multiply_fixed_06037CD0, r13
    jsr @r13
    nop
    mov.l @(CAR_X, r14), r3
    add r0, r3
    mov.l r3, @(CAR_X, r14)
    mov r8, r4
    mov r11, r5
    mov.l .L_multiply_fixed_06037CD0, r13
    jsr @r13
    nop
    mov.l @(CAR_Z, r14), r3
    add r0, r3
    mov.l r3, @(CAR_Z, r14)
    mov.l @r15+, r11
    lds.l @r15+, pr
    rts
    nop
    nop
