/* impact_shake_step: CCE's 06039BE4-06039DCB
 * Shakes the camera and the far background after an impact or a scrape. */
    .global impact_shake_step
impact_shake_step:
    mov.l r14, @-r15
    mov #CAR_PLAYER, r0
    mov.l r13, @-r15
    mov.b @(r0, r4), r0
    cmp/eq #0x1, r0
    bf .L_06039C02
    mov.l .L_TWO_CARS_06039CE8, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06039C02
    mov.w .L_CAR_CAMERA_YAW_06039CE2, r0
    mov.l @(r0, r4), r3
    add #0xC, r0
    bra .L_06039DBA
    mov.l r3, @(r0, r4)
.L_06039C02:
    mov.l .L_pool_06039CEC, r6
    mov.l .L_pool_06039CF0, r5
    mov.l @(CAR_SPEED, r4), r1
    tst r1, r1
    bf .L_06039C36
    mov.w .L_CAR_CAMERA_YAW_06039CE2, r0
    mov.l @(r0, r4), r3
    add #0xC, r0
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bf .L_06039C1E
    bra .L_06039DBA
    nop
.L_06039C1E:
    mov #CAR_PLAYER, r0
    mov.l .L_pool_06039CF4, r1
    mov.b @(r0, r4), r2
    mov.b @r1, r3
    extu.b r3, r3
    cmp/eq r3, r2
    bt .L_06039C30
    bra .L_06039DBA
    nop
.L_06039C30:
    mov #0x0, r2
    bra .L_06039DBA
    mov.w r2, @r6
.L_06039C36:
    mov.l .L_pool_06039CF8, r7
    mov.l .L_pool_06039CFC, r3
    mov.l @r3, r0
    mov.l .L_IS_REPLAY_06039D00, r1
    and #0x1, r0
    mov.b @r1, r2
    mov r0, r13
    tst r2, r2
    bf .L_06039D04
    mov.w .L_CAR_IMPACT_TICKS_06039CE4, r0
    mov.w @(r0, r4), r0
    tst r0, r0
    bt .L_06039D04
    mov r4, r0
    add #CAR_EVENTS, r0
    mov.b @r0, r0
    tst #0x8, r0
    bf .L_06039C66
    mov.w .L_CAR_IMPACT_TICKS_06039CE4, r0
    mov.w @(r0, r4), r14
    extu.w r14, r14
    shll r14
    bra .L_06039C72
    add r7, r14
.L_06039C66:
    mov.w .L_CAR_IMPACT_TICKS_06039CE4, r0
    mov.w @(r0, r4), r14
    extu.w r14, r14
    shll r14
    add r7, r14
    add #0x28, r14
.L_06039C72:
    tst r13, r13
    bt/s .L_06039CAE
    mov.w @r14, r14
    mov.w .L_CAR_CAMERA_YAW_06039CE2, r0
    mov.l @(r0, r4), r3
    add r14, r3
    add #0xC, r0
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bf .L_06039C8C
    bra .L_06039DBA
    nop
.L_06039C8C:
    mov.l .L_pool_06039CF4, r1
    mov #CAR_PLAYER, r0
    mov.b @r1, r3
    mov.b @(r0, r4), r2
    extu.b r3, r3
    cmp/eq r3, r2
    bt .L_06039C9E
    bra .L_06039DBA
    nop
.L_06039C9E:
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    bra .L_06039DBA
    mov.w r14, @r6
.L_06039CAE:
    mov.w .L_CAR_CAMERA_YAW_06039CE2, r0
    mov.l @(r0, r4), r3
    add #0xC, r0
    sub r14, r3
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bf .L_06039CC2
    bra .L_06039DBA
    nop
.L_06039CC2:
    mov #CAR_PLAYER, r0
    mov.l .L_pool_06039CF4, r1
    mov.b @(r0, r4), r2
    mov.b @r1, r3
    extu.b r3, r3
    cmp/eq r3, r2
    bf .L_06039DBA
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    neg r14, r14
    bra .L_06039DBA
    mov.w r14, @r6
.L_CAR_CAMERA_YAW_06039CE2:
    .2byte CAR_CAMERA_YAW
.L_CAR_IMPACT_TICKS_06039CE4:
    .2byte CAR_IMPACT_TICKS
.L_wpool_06039CE6:
    .2byte 0xFFFF
    .balign 4
.L_TWO_CARS_06039CE8:
    .4byte TWO_CARS
.L_pool_06039CEC:
    .4byte VDP2_SCXN2
.L_pool_06039CF0:
    .4byte SHARED_MODE
.L_pool_06039CF4:
    .4byte SHARED_LINK_PLAYER
.L_pool_06039CF8:
    .4byte DAT_0604F9F8
.L_pool_06039CFC:
    .4byte COURSE_TICKS
.L_IS_REPLAY_06039D00:
    .4byte IS_REPLAY
.L_06039D04:
    mov.l .L_IS_REPLAY_06039DC4, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_06039D9A
    mov.w .L_CAR_SCRAPE_TICKS_06039DC0, r0
    mov.w @(r0, r4), r1
    tst r1, r1
    bt .L_06039D9A
    mov r4, r0
    add #CAR_EVENTS, r0
    mov.b @r0, r0
    tst #0x8, r0
    bf .L_06039D2A
    mov.w .L_CAR_SCRAPE_TICKS_06039DC0, r0
    mov.w @(r0, r4), r14
    extu.w r14, r14
    shll r14
    bra .L_06039D36
    add r7, r14
.L_06039D2A:
    mov.w .L_CAR_SCRAPE_TICKS_06039DC0, r0
    mov.w @(r0, r4), r14
    extu.w r14, r14
    shll r14
    add r7, r14
    add #0x28, r14
.L_06039D36:
    tst r13, r13
    bt/s .L_06039D6A
    mov.w @r14, r14
    mov.w .L_CAR_CAMERA_YAW_06039DC2, r0
    mov.l @(r0, r4), r3
    add r14, r3
    add #0xC, r0
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bt .L_06039DBA
    mov.l .L_pool_06039DC8, r1
    mov #CAR_PLAYER, r0
    mov.b @r1, r3
    mov.b @(r0, r4), r2
    extu.b r3, r3
    cmp/eq r3, r2
    bf .L_06039DBA
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    bra .L_06039DBA
    mov.w r14, @r6
.L_06039D6A:
    mov.w .L_CAR_CAMERA_YAW_06039DC2, r0
    mov.l @(r0, r4), r3
    add #0xC, r0
    sub r14, r3
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bt .L_06039DBA
    mov #CAR_PLAYER, r0
    mov.l .L_pool_06039DC8, r1
    mov.b @(r0, r4), r2
    mov.b @r1, r3
    extu.b r3, r3
    cmp/eq r3, r2
    bf .L_06039DBA
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    shar r14
    neg r14, r14
    bra .L_06039DBA
    mov.w r14, @r6
.L_06039D9A:
    mov.w .L_CAR_CAMERA_YAW_06039DC2, r0
    mov.l @(r0, r4), r3
    add #0xC, r0
    mov.l r3, @(r0, r4)
    mov.b @r5, r0
    cmp/eq #0x2, r0
    bt .L_06039DBA
    mov.l .L_pool_06039DC8, r1
    mov #CAR_PLAYER, r0
    mov.b @r1, r3
    mov.b @(r0, r4), r2
    extu.b r3, r3
    cmp/eq r3, r2
    bf .L_06039DBA
    mov #0x0, r2
    mov.w r2, @r6
.L_06039DBA:
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_SCRAPE_TICKS_06039DC0:
    .2byte CAR_SCRAPE_TICKS
.L_CAR_CAMERA_YAW_06039DC2:
    .2byte CAR_CAMERA_YAW
    .balign 4
.L_IS_REPLAY_06039DC4:
    .4byte IS_REPLAY
.L_pool_06039DC8:
    .4byte SHARED_LINK_PLAYER
