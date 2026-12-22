/* road_direction_step: CCE's 060385CE-060386D7
 * Whether the car goes the wrong way (event 8), or points over 45 degrees off the road (0x400);
 * and which level it is on where the course crosses itself. */
    .global road_direction_step
road_direction_step:
    mov.l .L_COURSE_06038630, r6
    mov.l .L_pool_06038634, r5
    mov.l @(CAR_TRAVEL, r4), r7
    mov.w .L_CAR_BLOCK_DIR_06038610, r0
    mov.w @(r0, r4), r3
    sub r3, r7
    exts.w r7, r7
    mov.w .L_wpool_06038612, r3
    cmp/gt r3, r7
    bt .L_060385E8
    mov.w .L_wpool_06038614, r1
    cmp/ge r1, r7
    bt .L_06038658
.L_060385E8:
    mov.l @(CAR_EVENTS, r4), r0
    or #0x8, r0
    mov.l r0, @(CAR_EVENTS, r4)
    mov.b @r6, r2
    mov.w .L_CAR_SECTOR_06038616, r0
    extu.b r2, r2
    shll2 r2
    add r5, r2
    mov.w @r2, r3
    mov.w @(r0, r4), r2
    cmp/eq r2, r3
    bf .L_0603863C
    mov.l .L_pool_06038638, r2
    bra .L_06038674
    nop
.L_CAR_CORNERS_06038606:
    .2byte CAR_CORNERS
.L_wpool_06038608:
    .2byte 0x2CBF
.L_wpool_0603860A:
    .2byte 0x0120
.L_wpool_0603860C:
    .2byte 0xD16B
.L_wpool_0603860E:
    .2byte 0xAE95
.L_CAR_BLOCK_DIR_06038610:
    .2byte CAR_BLOCK_DIR
.L_wpool_06038612:
    .2byte 0x4000
.L_wpool_06038614:
    .2byte 0xC000
.L_CAR_SECTOR_06038616:
    .2byte CAR_SECTOR
    .balign 4
.L_pool_06038618:
    .4byte 0x00020581
.L_cosine_0603861C:
    .4byte cosine
.L_multiply_fixed_06038620:
    .4byte multiply_fixed
.L_sine_06038624:
    .4byte sine
.L_pool_06038628:
    .4byte 0xFFFF5341
.L_pool_0603862C:
    .4byte 0x0001FA5E
.L_COURSE_06038630:
    .4byte COURSE
.L_pool_06038634:
    .4byte DAT_0604F9BC
.L_pool_06038638:
    .4byte 0x00220000
.L_0603863C:
    mov.b @r6, r1
    extu.b r1, r1
    mov.w .L_CAR_SECTOR_060386C2, r3
    shll2 r1
    add r5, r1
    add r4, r3
    mov.w @(2, r1), r0
    mov.w @r3, r3
    cmp/eq r3, r0
    bf .L_06038694
    mov.l .L_pool_060386D0, r3
    mov.w .L_wpool_060386C4, r0
    bra .L_06038694
    mov.l r3, @(r0, r4)
.L_06038658:
    mov.l @(CAR_EVENTS, r4), r1
    mov #-0x9, r2
    mov.w .L_CAR_SECTOR_060386C2, r0
    and r2, r1
    mov.l r1, @(CAR_EVENTS, r4)
    mov.b @r6, r3
    extu.b r3, r3
    shll2 r3
    add r5, r3
    mov.w @r3, r2
    mov.w @(r0, r4), r3
    cmp/eq r3, r2
    bf .L_0603867A
    mov.l .L_pool_060386D0, r2
.L_06038674:
    mov.w .L_wpool_060386C4, r0
    bra .L_06038694
    mov.l r2, @(r0, r4)
.L_0603867A:
    mov.b @r6, r1
    mov.w .L_CAR_SECTOR_060386C2, r3
    extu.b r1, r1
    shll2 r1
    add r5, r1
    mov.w @(2, r1), r0
    add r4, r3
    mov.w @r3, r3
    cmp/eq r3, r0
    bf .L_06038694
    mov.l .L_pool_060386D4, r3
    mov.w .L_wpool_060386C4, r0
    mov.l r3, @(r0, r4)
.L_06038694:
    mov.w .L_CAR_BLOCK_DIR_060386C6, r0
    mov.w @(r0, r4), r3
    add #-0x52, r0
    mov.w @(r0, r4), r5
    sub r3, r5
    exts.w r5, r5
    mov.w .L_wpool_060386C8, r3
    cmp/gt r3, r5
    bt .L_060386AC
    mov.w .L_wpool_060386CA, r1
    cmp/ge r1, r5
    bt .L_060386B6
.L_060386AC:
    mov.l @(CAR_EVENTS, r4), r2
    mov.w .L_wpool_060386CC, r3
    or r3, r2
    bra .L_060386BE
    mov.l r2, @(CAR_EVENTS, r4)
.L_060386B6:
    mov.l @(CAR_EVENTS, r4), r0
    mov.w .L_wpool_060386CE, r1
    and r1, r0
    mov.l r0, @(CAR_EVENTS, r4)
.L_060386BE:
    rts
    nop
.L_CAR_SECTOR_060386C2:
    .2byte CAR_SECTOR
.L_wpool_060386C4:
    .2byte 0x012C
.L_CAR_BLOCK_DIR_060386C6:
    .2byte CAR_BLOCK_DIR
.L_wpool_060386C8:
    .2byte 0x2000
.L_wpool_060386CA:
    .2byte 0xE000
.L_wpool_060386CC:
    .2byte 0x0400
.L_wpool_060386CE:
    .2byte 0xFBFF
    .balign 4
.L_pool_060386D0:
    .4byte 0x00224000
.L_pool_060386D4:
    .4byte 0x00220000
