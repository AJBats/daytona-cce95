/* off_course_step: CCE's 06039110-06039201
 * Counts how long all four wheels have been off the road; after 240 ticks moves the car back to
 * it. */
    .global off_course_step
off_course_step:
    mov.l r14, @-r15
    mov r4, r14
    mov.w .L_wpool_06039162, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.w @(r0, r14), r3
    tst r3, r3
    bf/s .L_060391BE
    mov #0x1, r13
    mov #CAR_SURFACE_2, r0
    mov.l @(r0, r14), r3
    mov #CAR_SURFACE_1, r0
    mov.l @(r0, r14), r4
    or r3, r4
    mov #CAR_SURFACE_3, r0
    mov.l @(r0, r14), r2
    mov #CAR_SURFACE_4, r0
    mov.l @(r0, r14), r3
    or r2, r4
    mov.l .L_COURSE_06039168, r2
    or r3, r4
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0603916C
    mov #0x0, r12
    mov.w .L_CAR_SECTOR_06039164, r0
    mov.w @(r0, r14), r3
    mov.w .L_wpool_06039166, r1
    extu.w r3, r3
    cmp/ge r1, r3
    bf .L_0603916C
    mov.w .L_wpool_06039162, r0
    mov.w r12, @(r0, r14)
    add #0x2, r0
    bra .L_060391F8
    mov.w r12, @(r0, r14)
.L_wpool_0603915A:
    .2byte 0x01C3
.L_wpool_0603915C:
    .2byte 0xDFFF
.L_CAR_SOUND_TIMER_0603915E:
    .2byte CAR_SOUND_TIMER
.L_wpool_06039160:
    .2byte 0x0258
.L_wpool_06039162:
    .2byte 0x01AE
.L_CAR_SECTOR_06039164:
    .2byte CAR_SECTOR
.L_wpool_06039166:
    .2byte 0x0080
    .balign 4
.L_COURSE_06039168:
    .4byte COURSE
.L_0603916C:
    tst r13, r4
    bf .L_060391B4
    mov.w .L_wpool_06039292, r0
    mov.w @(r0, r14), r3
    add #0x1, r3
    mov.w r3, @(r0, r14)
    mov.w @(r0, r14), r2
    mov.w .L_wpool_06039294, r3
    cmp/ge r3, r2
    bf .L_060391F8
    mov.w .L_wpool_06039296, r0
    mov #0x20, r1
    mov.w r1, @(r0, r14)
    add #0x2, r0
    mov.w r12, @(r0, r14)
    bsr find_way_back
    mov r14, r4
    mov #0x3, r3
    mov.l r12, @(CAR_SPEED, r14)
    mov.l r12, @(CAR_KMH, r14)
    mov.w .L_wpool_06039298, r4
    mov.w .L_CAR_RPM_0603929A, r0
    mov.l r4, @(r0, r14)
    add #0x4, r0
    mov.l r4, @(r0, r14)
    mov #CAR_SURFACE_1, r0
    mov.l r13, @(r0, r14)
    mov #CAR_SURFACE_2, r0
    mov.l r13, @(r0, r14)
    mov #CAR_SURFACE_3, r0
    mov.l r13, @(r0, r14)
    mov #CAR_SURFACE_4, r0
    mov.l r13, @(r0, r14)
    mov #CAR_MODE, r0
    bra .L_060391F8
    mov.l r3, @(r0, r14)
.L_060391B4:
    mov.w .L_wpool_06039296, r0
    mov.w r12, @(r0, r14)
    add #0x2, r0
    bra .L_060391F8
    mov.w r12, @(r0, r14)
.L_060391BE:
    mov.w .L_wpool_06039296, r0
    mov.w @(r0, r14), r2
    add #-0x1, r2
    mov.w r2, @(r0, r14)
    add #-0x76, r0
    mov.l @r14, r1
    mov.l @(r0, r14), r3
    add r3, r1
    add #0x4, r0
    mov.l r1, @r14
    mov.l @(r0, r14), r3
    mov.l @(CAR_Z, r14), r2
    add #0x6A, r0
    add r3, r2
    mov.l r2, @(CAR_Z, r14)
    mov.w @(r0, r14), r3
    mov.w @(CAR_YAW, r14), r0
    add r3, r0
    mov.w r0, @(CAR_YAW, r14)
    mov.w @(CAR_YAW, r14), r0
    mov.l r0, @(CAR_TRAVEL, r14)
    mov.w @(CAR_YAW, r14), r0
    mov.l r0, @(CAR_HEADING, r14)
    mov.w .L_wpool_06039296, r0
    mov.w @(r0, r14), r3
    tst r3, r3
    bf .L_060391F8
    mov #CAR_MODE, r0
    mov.l r13, @(r0, r14)
.L_060391F8:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
