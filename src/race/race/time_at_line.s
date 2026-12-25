/* time_at_line: CCE's 0602CB26-0602CC73
 * r0 = the time r4, less the part of the tick since the car crossed the line. */
    .global time_at_line
time_at_line:
    mov #0x1, r1
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x28, r15
    mov.l .L_pool_0602CC5C, r2
    mov.l r4, @(8, r15)
    mov.b @r2, r3
    cmp/gt r1, r3
    bf .L_0602CB42
    bra .L_0602CC44
    nop
.L_0602CB42:
    mov r15, r5
    mov.l .L_CAMERA_CAR_0602CC60, r13
    add #0x20, r5
    mov.w .L_CAR_COURSE_BLOCK_0602CC54, r0
    mov r5, r3
    mov.l @r13, r4
    mov r3, r6
    mov.l @(r0, r4), r4
    mov r15, r5
    mov.l r3, @(4, r15)
    add #0x4, r6
    mov.l @(4, r4), r2
    add #0x18, r5
    mov.l r2, @r3
    mov r5, r2
    mov.l @(8, r4), r3
    mov r2, r7
    mov.w .L_wpool_0602CC56, r5
    add #0x4, r7
    mov.l r3, @r6
    mov.l r2, @r15
    mov.l @(28, r4), r3
    mov.l r3, @r2
    mov.l @(32, r4), r2
    mov.l r2, @r7
    mov.l @r6, r3
    mov r2, r1
    sub r3, r1
    mov r1, r4
    mov.l @(4, r15), r3
    mov.l @r15, r1
    mov.l @r3, r2
    mov.l r2, @(12, r15)
    mov.l @r1, r1
    sub r2, r1
    mov.l .L_pool_0602CC64, r3
    jsr @r3
    mov r5, r0
    mov.l .L_pool_0602CC64, r3
    jsr @r3
    mov r4, r1
    mov.l @r13, r2
    mov r0, r4
    mov.l @(12, r15), r3
    mov r15, r7
    mov.l @r2, r1
    add #0x10, r7
    mul.l r4, r4
    sub r3, r1
    mov.l r1, @r7
    mov r15, r3
    add #0x14, r3
    mov.l r3, @(12, r15)
    mov.l @r13, r2
    mov.l @r6, r1
    mov.l @(CAR_Z, r2), r0
    sts macl, r6
    mov.l .L_pool_0602CC64, r2
    sub r1, r0
    mov.l r0, @r3
    mov.l .L_pool_0602CC68, r3
    mov.l @(12, r15), r1
    add r3, r6
    mov.l @r1, r1
    shar r6
    shar r6
    shar r6
    shar r6
    shar r6
    shar r6
    shar r6
    shar r6
    jsr @r2
    mov r5, r0
    mov.l r0, @r15
    mul.l r4, r0
    mov.l @r7, r2
    sts macl, r1
    add r2, r1
    mov.l r2, @(4, r15)
    mov.l .L_pool_0602CC64, r2
    jsr @r2
    mov r6, r0
    mov.l @(4, r15), r1
    mov r0, r14
    mov.l .L_pool_0602CC64, r2
    mul.l r14, r4
    sts macl, r12
    shar r12
    shar r12
    shar r12
    shar r12
    shar r12
    shar r12
    shar r12
    shar r12
    jsr @r2
    mov r5, r0
    sub r0, r14
    mov.l @r15, r2
    sub r2, r12
    mul.l r14, r14
    sts macl, r4
    mul.l r12, r12
    sts macl, r1
    add r1, r4
    mov.l .L_square_root_0602CC6C, r1
    jsr @r1
    nop
    mov.l @r13, r1
    mov r0, r4
    mov.l .L_pool_0602CC70, r3
    mov.l @(CAR_KMH, r1), r1
    shll8 r1
    jsr @r3
    mov #0x6C, r0
    mov r0, r5
    mov.l .L_pool_0602CC64, r2
    jsr @r2
    mov r4, r1
    mov r0, r4
    mov.w .L_wpool_0602CC58, r3
    mul.l r3, r4
    mov.l @(8, r15), r2
    sts macl, r4
    shlr16 r4
    exts.w r4, r4
    sub r4, r2
    mov.l r2, @(8, r15)
.L_0602CC44:
    mov.l @(8, r15), r0
    add #0x28, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_COURSE_BLOCK_0602CC54:
    .2byte CAR_COURSE_BLOCK
.L_wpool_0602CC56:
    .2byte 0x0100
.L_wpool_0602CC58:
    .2byte 0x0354
.L_wpool_0602CC5A:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602CC5C:
    .4byte SHARED_MODE
.L_CAMERA_CAR_0602CC60:
    .4byte CAMERA_CAR
.L_pool_0602CC64:
    .4byte main_divide_long
.L_pool_0602CC68:
    .4byte 0x00010000
.L_square_root_0602CC6C:
    .4byte square_root
.L_pool_0602CC70:
    .4byte main_divide_unsigned
