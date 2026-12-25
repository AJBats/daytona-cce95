/* pit_check: CCE's 060313FC-06031649
 * Whether the car has come into the pit, by its place or the ground under it, and starts the
 * stop. r0 = 1 if so. */
    .global pit_check
pit_check:
    mov.l r14, @-r15
    mov #0x0, r5
    mov.l .L_pool_06031490, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x1, r12
    mov.l .L_CAMERA_CAR_060314A0, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r11
    mov.l r9, @-r15
    extu.b r11, r14
    mov.l .L_COURSE_0603149C, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_TWO_CARS_06031494, r8
    mov.b r5, @(r0, r14)
    mov.l .L_pool_06031498, r9
    mov.l @r13, r4
    mov.b @r10, r7
    mov r4, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    bt/s .L_06031436
    extu.b r7, r7
    bra .L_06031548
    nop
.L_06031436:
    mov r7, r0
    cmp/eq #0x3, r0
    bt/s .L_060314A8
    mov r5, r6
    shll2 r7
    mov.l .L_pool_060314A4, r2
    shll2 r7
    add r2, r7
    mov.l r7, @r15
    mov.l @r15, r3
    mov r4, r7
    add #0x4, r3
    mov.l r3, @r15
    add #-0x4, r3
    mov.l @r3, r1
    mov.l @r7, r3
    cmp/gt r1, r3
    bf .L_060314CA
    mov.l @r15, r3
    add #0x4, r3
    mov.l r3, @r15
    add #-0x4, r3
    mov.l @r3, r1
    mov.l @(CAR_Z, r7), r3
    cmp/gt r1, r3
    bf .L_060314CA
    mov r4, r7
    mov.l @r15, r3
    add #0x4, r3
    mov.l r3, @r15
    add #-0x4, r3
    mov.l @r7, r1
    mov.l @r3, r2
    cmp/ge r2, r1
    bt .L_060314CA
    mov.l @r15, r0
    add #0x4, r0
    mov.l r0, @r15
    add #-0x4, r0
    mov.l @(CAR_Z, r7), r1
    mov.l @r0, r2
    cmp/ge r2, r1
    bt .L_060314CA
    bra .L_060314CA
    mov r12, r6
    .balign 4
.L_pool_06031490:
    .4byte PIT_CLOCK_STOPS
.L_TWO_CARS_06031494:
    .4byte TWO_CARS
.L_pool_06031498:
    .4byte IN_PIT_LANE
.L_COURSE_0603149C:
    .4byte COURSE
.L_CAMERA_CAR_060314A0:
    .4byte CAMERA_CAR
.L_pool_060314A4:
    .4byte DAT_0604F3FC
.L_060314A8:
    mov #CAR_SURFACE_1, r0
    mov.l @(r0, r4), r0
    cmp/eq #0x21, r0
    bf .L_060314CA
    mov #CAR_SURFACE_2, r0
    mov.l @(r0, r4), r0
    cmp/eq #0x21, r0
    bf .L_060314CA
    mov #CAR_SURFACE_3, r0
    mov.l @(r0, r4), r0
    cmp/eq #0x21, r0
    bf .L_060314CA
    mov #CAR_SURFACE_4, r0
    mov.l @(r0, r4), r0
    cmp/eq #0x21, r0
    bf .L_060314CA
    mov r12, r6
.L_060314CA:
    extu.b r6, r6
    tst r6, r6
    bt .L_06031548
    mov.l .L_PLAYER_RECORD_060315B0, r2
    mov.l @r2, r3
    mov.l .L_RACE_LAPS_060315B4, r1
    mov.w @(8, r3), r0
    mov.w @r1, r3
    cmp/hs r3, r0
    bt .L_06031538
    mov #0x9, r3
    mov.w .L_CAR_TYPE_060315AC, r0
    mov.w @(r0, r4), r0
    extu.w r0, r0
    cmp/ge r3, r0
    bt .L_06031538
    mov r4, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x20, r0
    bf .L_06031538
    mov.l .L_pool_060315B8, r0
    extu.b r11, r3
    mov.l .L_CAMERA_060315CC, r4
    shll r3
    mov.b r12, @(r0, r14)
    mov.l .L_pool_060315BC, r0
    mov.b r5, @(r0, r14)
    mov.l .L_pool_060315C0, r0
    mov.w r5, @(r0, r3)
    mov #0x4, r3
    mov.l .L_pool_060315C4, r0
    mov.b r5, @(r0, r14)
    mov.l .L_pool_060315C8, r0
    mov.b r5, @(r0, r14)
    mov.l @r13, r2
    mov #CAR_MODE, r0
    mov.l r3, @(r0, r2)
    mov #CAM_VIEW, r0
    mov.l @r4, r3
    mov r3, r2
    mov.b @(r0, r2), r1
    mov #0x48, r0
    mov.b r1, @(r0, r3)
    mov.l .L_pool_060315D0, r0
    mov.l .L_IS_REPLAY_060315D8, r3
    mov.b r5, @(r0, r14)
    mov.l .L_pool_060315D4, r0
    mov.b r5, @(r0, r14)
    mov.b @r3, r1
    tst r1, r1
    bt .L_06031538
    mov.l .L_camera_to_car_060315DC, r2
    jsr @r2
    nop
.L_06031538:
    mov.b @r8, r3
    tst r3, r3
    bt .L_06031544
    extu.b r11, r2
    tst r2, r2
    bf .L_06031548
.L_06031544:
    mov r9, r0
    mov.b r12, @(r0, r14)
.L_06031548:
    mov.l .L_PLAYER_RECORD_060315B0, r2
    mov.l @r2, r3
    mov.b @(6, r3), r0
    tst r0, r0
    bt .L_06031632
    mov.b @r10, r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bt .L_060315FA
    mov.b @r10, r1
    mov.l .L_pool_060315E0, r3
    extu.b r1, r1
    shll2 r1
    shll2 r1
    add r3, r1
    mov r1, r2
    mov.l r1, @r15
    add #0x4, r2
    mov.l @r13, r4
    mov.l r2, @r15
    add #-0x4, r2
    mov.l @r2, r1
    mov.l @r4, r2
    cmp/gt r1, r2
    bf .L_06031632
    mov.l @r15, r2
    add #0x4, r2
    mov.l r2, @r15
    add #-0x4, r2
    mov.l @r2, r1
    mov.l @(CAR_Z, r4), r2
    cmp/gt r1, r2
    bf .L_06031632
    mov.l @r13, r4
    mov.l @r15, r3
    add #0x4, r3
    mov.l r3, @r15
    add #-0x4, r3
    mov.l @r4, r1
    mov.l @r3, r2
    cmp/ge r2, r1
    bt .L_06031632
    mov.l @r15, r0
    add #0x4, r0
    mov.l r0, @r15
    add #-0x4, r0
    mov.l @(CAR_Z, r4), r1
    mov.l @r0, r2
    bra .L_060315E4
    nop
.L_CAR_TYPE_060315AC:
    .2byte CAR_TYPE
.L_wpool_060315AE:
    .2byte 0xFFFF
    .balign 4
.L_PLAYER_RECORD_060315B0:
    .4byte PLAYER_RECORD
.L_RACE_LAPS_060315B4:
    .4byte RACE_LAPS
.L_pool_060315B8:
    .4byte PIT_CLOCK_STOPS
.L_pool_060315BC:
    .4byte PIT_STEP
.L_pool_060315C0:
    .4byte PIT_TICKS
.L_pool_060315C4:
    .4byte PIT_CREW_ON
.L_pool_060315C8:
    .4byte STEERING_ALLOWED
.L_CAMERA_060315CC:
    .4byte CAMERA
.L_pool_060315D0:
    .4byte PIT_SIGN_TICKS
.L_pool_060315D4:
    .4byte PIT_SIGN_SHOWN
.L_IS_REPLAY_060315D8:
    .4byte IS_REPLAY
.L_camera_to_car_060315DC:
    .4byte camera_to_car
.L_pool_060315E0:
    .4byte DAT_0604F44C
.L_060315E4:
    cmp/ge r2, r1
    bt .L_06031632
    mov.b @r8, r0
    tst r0, r0
    bt .L_060315F4
    extu.b r11, r11
    tst r11, r11
    bf .L_06031632
.L_060315F4:
    add r14, r9
    bra .L_06031632
    mov.b r12, @r9
.L_060315FA:
    mov #CAR_SURFACE_1, r1
    mov.l @r13, r0
    mov.l @(r0, r1), r0
    cmp/eq #0x41, r0
    bt .L_06031622
    mov.l @r13, r0
    mov #CAR_SURFACE_2, r3
    mov.l @(r0, r3), r0
    cmp/eq #0x41, r0
    bt .L_06031622
    mov #CAR_SURFACE_3, r2
    mov.l @r13, r0
    mov.l @(r0, r2), r0
    cmp/eq #0x41, r0
    bt .L_06031622
    mov.l @r13, r0
    mov #CAR_SURFACE_4, r3
    mov.l @(r0, r3), r0
    cmp/eq #0x41, r0
    bf .L_06031632
.L_06031622:
    mov.b @r8, r1
    tst r1, r1
    bt .L_0603162E
    extu.b r11, r11
    tst r11, r11
    bf .L_06031632
.L_0603162E:
    add r14, r9
    mov.b r12, @r9
.L_06031632:
    mov.l .L_pool_060316F0, r0
    mov.b @(r0, r14), r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
