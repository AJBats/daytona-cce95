/* two_player_cars_step: CCE's 060394A8-0603976B
 * The two players' cars together: catch-up, contact, and the sound of one passing the other. */
    .global two_player_cars_step
two_player_cars_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_cache_clear_06039550, r3
    add #-0x4, r15
    jsr @r3
    nop
    mov.l .L_CARS_06039554, r14
    mov #CAR_MODE, r0
    mov r14, r4
    mov.l @(r0, r4), r5
    tst r5, r5
    bt .L_060394D2
    mov r5, r0
    cmp/eq #0x1, r0
    bf .L_060394D8
.L_060394D2:
    mov.l .L_two_player_catch_up_06039558, r2
    jsr @r2
    nop
.L_060394D8:
    mov.w .L_wpool_0603954A, r13
    mov r14, r4
    add r13, r4
    mov #CAR_MODE, r0
    mov.l @(r0, r4), r5
    tst r5, r5
    bt .L_060394EC
    mov r5, r0
    cmp/eq #0x1, r0
    bf .L_060394F2
.L_060394EC:
    mov.l .L_two_player_catch_up_06039558, r2
    jsr @r2
    nop
.L_060394F2:
    mov #CAR_MODE, r0
    mov.l @(r0, r14), r0
    cmp/eq #0x4, r0
    bf/s .L_06039500
    mov r0, r4
    bra .L_06039748
    nop
.L_06039500:
    mov r4, r0
    cmp/eq #0x5, r0
    bf .L_0603950A
    bra .L_06039748
    nop
.L_0603950A:
    mov.w .L_wpool_0603954C, r0
    mov.l @(r0, r14), r0
    cmp/eq #0x4, r0
    bf .L_06039516
    bra .L_06039748
    nop
.L_06039516:
    mov.w .L_wpool_0603954C, r0
    mov.l @(r0, r14), r0
    cmp/eq #0x5, r0
    bf .L_06039522
    bra .L_06039748
    nop
.L_06039522:
    mov r14, r5
    mov.l @r5, r12
    mov r14, r4
    add r13, r4
    mov.l @r4, r3
    sub r3, r12
    cmp/pz r12
    mov.l @(CAR_Z, r4), r3
    mov.l @(CAR_Z, r5), r4
    bt/s .L_0603953A
    sub r3, r4
    neg r12, r12
.L_0603953A:
    cmp/pz r4
    bt .L_06039540
    neg r4, r4
.L_06039540:
    cmp/gt r4, r12
    bf .L_0603955C
    shar r4
    bra .L_06039564
    shar r4
.L_wpool_0603954A:
    .2byte 0x01D8
.L_wpool_0603954C:
    .2byte 0x0234
.L_wpool_0603954E:
    .2byte 0xFFFF
    .balign 4
.L_cache_clear_06039550:
    .4byte cache_clear
.L_CARS_06039554:
    .4byte CARS
.L_two_player_catch_up_06039558:
    .4byte two_player_catch_up
.L_0603955C:
    mov r12, r2
    shar r2
    shar r2
    mov r2, r12
.L_06039564:
    mov.l .L_pool_06039678, r3
    add r4, r12
    cmp/ge r3, r12
    bt/s .L_060395EC
    mov #0x0, r10
    mov.l .L_CARS_0603967C, r1
    mov.l .L_pool_06039680, r2
    mov.l @(40, r1), r0
    cmp/ge r2, r0
    bt .L_060395EC
    mov.l .L_CAR_2_06039684, r3
    mov.l .L_pool_06039680, r2
    mov.l @(40, r3), r0
    cmp/ge r2, r0
    bt .L_060395EC
    mov r12, r6
    mov.l .L_car_contact_two_player_06039688, r3
    mov r14, r5
    mov r14, r4
    mov.l r4, @r15
    jsr @r3
    add r13, r5
    mov.l @r15, r2
    mov.l @(36, r2), r1
    tst r1, r1
    bf .L_060395BC
    mov.w .L_CAR_IMPACT_TICKS_06039670, r0
    mov #-0x41, r2
    mov r14, r4
    mov.w r10, @(r0, r4)
    add #0x20, r0
    mov.w r10, @(r0, r4)
    mov.l @(CAR_EVENTS, r4), r3
    and r2, r3
    mov r3, r1
    mov.w .L_wpool_06039672, r3
    and r3, r1
    mov r1, r2
    add #-0x80, r3
    and r3, r2
    mov.w .L_wpool_06039674, r3
    mov r2, r1
    and r3, r1
    mov.l r1, @(CAR_EVENTS, r4)
.L_060395BC:
    mov r14, r2
    add r13, r2
    mov.l @(CAR_SPEED, r2), r0
    tst r0, r0
    bf .L_060395EC
    mov r14, r4
    mov.w .L_CAR_IMPACT_TICKS_06039670, r0
    mov #-0x41, r2
    add r13, r4
    mov.w r10, @(r0, r4)
    add #0x20, r0
    mov.w r10, @(r0, r4)
    mov.l @(CAR_EVENTS, r4), r3
    and r2, r3
    mov r3, r1
    mov.w .L_wpool_06039672, r3
    and r3, r1
    mov r1, r2
    add #-0x80, r3
    and r3, r2
    mov.w .L_wpool_06039674, r3
    mov r2, r1
    and r3, r1
    mov.l r1, @(CAR_EVENTS, r4)
.L_060395EC:
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    movt r0
    add #-0x1, r0
    neg r0, r0
    cmp/eq #0x1, r0
    bf .L_06039630
    mov.w .L_wpool_06039676, r0
    mov.b @(r0, r14), r0
    tst #0x8, r0
    movt r0
    add #-0x1, r0
    neg r0, r0
    cmp/eq #0x1, r0
    bf .L_06039630
    mov r14, r2
    mov.l @(CAR_KMH, r14), r1
    add r13, r2
    mov.l @(CAR_KMH, r2), r3
    cmp/hi r3, r1
    bf .L_06039624
    mov r14, r0
    add r13, r0
    mov.l @(CAR_KMH, r0), r3
    bra .L_0603962C
    mov.l @(CAR_KMH, r14), r11
.L_06039624:
    mov.l @(CAR_KMH, r14), r3
    mov r14, r11
    add r13, r11
    mov.l @(CAR_KMH, r11), r11
.L_0603962C:
    bra .L_060396AC
    sub r3, r11
.L_06039630:
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    movt r0
    add #-0x1, r0
    neg r0, r0
    cmp/eq #0x1, r0
    bf .L_0603964A
    mov.w .L_wpool_06039676, r0
    mov.b @(r0, r14), r0
    tst #0x8, r0
    bt .L_06039664
.L_0603964A:
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    bf .L_0603968C
    mov.w .L_wpool_06039676, r0
    mov.b @(r0, r14), r0
    tst #0x8, r0
    movt r0
    add #-0x1, r0
    neg r0, r0
    cmp/eq #0x1, r0
    bf .L_0603968C
.L_06039664:
    mov r14, r11
    add r13, r11
    mov.l @(CAR_KMH, r11), r3
    mov.l @(CAR_KMH, r14), r11
    bra .L_060396AC
    add r3, r11
.L_CAR_IMPACT_TICKS_06039670:
    .2byte CAR_IMPACT_TICKS
.L_wpool_06039672:
    .2byte 0xFF7F
.L_wpool_06039674:
    .2byte 0xFDFF
.L_wpool_06039676:
    .2byte 0x020B
    .balign 4
.L_pool_06039678:
    .4byte 0x0004B333
.L_CARS_0603967C:
    .4byte CARS
.L_pool_06039680:
    .4byte 0x00010000
.L_CAR_2_06039684:
    .4byte CAR_2
.L_car_contact_two_player_06039688:
    .4byte car_contact_two_player
.L_0603968C:
    mov.l @(CAR_KMH, r14), r2
    mov r14, r1
    add r13, r1
    mov.l @(CAR_KMH, r1), r3
    cmp/hi r3, r2
    bf .L_060396A2
    mov r14, r0
    add r13, r0
    mov.l @(CAR_KMH, r0), r3
    bra .L_060396AA
    mov.l @(CAR_KMH, r14), r11
.L_060396A2:
    mov r14, r11
    mov.l @(CAR_KMH, r14), r3
    add r13, r11
    mov.l @(CAR_KMH, r11), r11
.L_060396AA:
    sub r3, r11
.L_060396AC:
    mov.l .L_pool_06039760, r4
    cmp/gt r4, r12
    bt .L_06039744
    mov.l .L_pool_06039764, r2
    mov.l @r2, r3
    cmp/gt r4, r3
    bf .L_06039744
    mov r14, r5
    mov.l .L_how_far_to_side_06039768, r3
    mov r14, r4
    jsr @r3
    add r13, r4
    cmp/pz r0
    bt/s .L_060396D0
    mov r14, r0
    mov #0x1, r9
    bra .L_060396D4
    mov r10, r8
.L_060396D0:
    mov r10, r9
    mov #0x1, r8
.L_060396D4:
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    bt/s .L_060396E2
    mov r14, r2
    mov #0x1, r3
    xor r3, r9
.L_060396E2:
    add r13, r2
    mov r2, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    bt .L_060396F2
    mov #0x1, r2
    xor r2, r8
.L_060396F2:
    mov.w .L_wpool_0603975C, r3
    cmp/hi r3, r11
    bf .L_06039708
    mov r9, r6
    add #0x9, r6
    mov #0x0, r5
    bsr car_sound
    mov r14, r4
    mov r8, r6
    bra .L_0603971C
    add #0x9, r6
.L_06039708:
    mov.w .L_wpool_0603975E, r1
    cmp/hi r1, r11
    bf .L_06039728
    mov r9, r6
    add #0xB, r6
    mov #0x0, r5
    bsr car_sound
    mov r14, r4
    mov r8, r6
    add #0xB, r6
.L_0603971C:
    mov #0x0, r5
    mov r14, r4
    bsr car_sound
    add r13, r4
    bra .L_06039744
    nop
.L_06039728:
    mov #0x32, r0
    cmp/hi r0, r11
    bf .L_06039744
    mov r9, r6
    add #0xD, r6
    mov #0x0, r5
    bsr car_sound
    mov r14, r4
    mov r8, r6
    add #0xD, r6
    mov #0x0, r5
    mov r14, r4
    bsr car_sound
    add r13, r4
.L_06039744:
    mov.l .L_pool_06039764, r2
    mov.l r12, @r2
.L_06039748:
    mov.l .L_coach_touch_two_player, r2
    jsr @r2
    nop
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
.L_wpool_0603975C:
    .2byte 0x00FA
.L_wpool_0603975E:
    .2byte 0x0096
    .balign 4
.L_pool_06039760:
    .4byte 0x000A0000
.L_coach_touch_two_player:
    .4byte coach_touch
.L_pool_06039764:
    .4byte CARS_APART_WAS
.L_how_far_to_side_06039768:
    .4byte how_far_to_side
