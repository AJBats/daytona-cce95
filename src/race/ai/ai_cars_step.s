/* ai_cars_step: CCE's 0603E14C-0603E33F
 * A tick of the computer's cars: distance, laps, how closely each must be run, its sounds, then
 * the slave CPU runs one in four and the master the rest. */
    .global ai_cars_step
ai_cars_step:
    sts.l pr, @-r15
    /* == Ultimate: arcade_ai == */
    mov.l .L_pool_arcade_unlean, r0
    jsr @r0
    nop
    mov.l .L_pool_0603E2E4, r0
    add r0, r15
    mov r15, r13
    mov.l r0, @-r15
    mov.l .L_pool_0603E2E8, r4
    mov #0x0, r11
    mov.l r11, @r4
    add #0x4, r4
    mov.w r11, @r4
    mov.l .L_pool_0603E2EC, r4
    mov.l .L_ai_cars_order_step_0603E2F0, r0
    jsr @r0
    nop
    mov.l .L_AI_CAR_COUNT_0603E2F4, r0
    mov.l .L_pool_0603E2F8, r10
    mov.b @r0, r12
    mov.l @r10, r14
    tst r12, r12
    bt .L_0603E214
    mov.l .L_COURSE_0603E2FC, r2
    mov.l .L_CARS_0603E300, r10
    mov.b @r2, r2
    mov.l @(CAR_EVENTS, r10), r1
    tst r2, r2
    mov.w .L_CAR_SECTOR_0603E2DE, r3
    add r10, r3
    mov #0x7F, r4
    mov.w @r3, r0
    bf .L_0603E198
    add #0x1, r4
    cmp/ge r4, r0
    bf .L_0603E198
    mov.w .L_CAR_BLOCK_NUMBER_0603E2E0, r3
    add r10, r3
    mov.w @r3, r4
    bra .L_0603E19A
    shlr r4
.L_0603E198:
    mov r0, r4
.L_0603E19A:
    mov #0x8, r2
    mov #-0x1, r3
    tst r2, r1
    bt .L_0603E1A4
    neg r3, r3
.L_0603E1A4:
    mov.l .L_pool_0603E304, r1
    add r3, r4
    mov.w @r1, r1
    cmp/pz r4
    bt .L_0603E1B2
    bra .L_0603E1B8
    add r1, r4
.L_0603E1B2:
    cmp/ge r1, r4
    bf .L_0603E1B8
    sub r1, r4
.L_0603E1B8:
    mov.l r4, @(12, r13)
    mov.l @(CAR_X, r10), r1
    mov.l @(CAR_Z, r10), r2
    mov.l .L_pool_0603E308, r0
    mov.l .L_RACE_LAPS_0603E30C, r5
    mov.l r1, @(4, r13)
    mov.b @r0, r1
    mov.l r2, @(8, r13)
    mov.w @r5, r5
    mov.l r1, @(16, r13)
    mov.l r5, @(20, r13)
    mov.l r10, @(0, r13)
.L_0603E1D0:
    ldc r14, gbr
    mov.l @(72, gbr), r0
    mov.l @(44, r14), r1
    shlr16 r0
    add r0, r1
    mov.l @(136, gbr), r0
    mov.l r1, @(44, r14)
    mov.l @(12, r13), r4
    mov r0, r5
    mov.w @(128, gbr), r0
    mov.b @(r0, r5), r5
    extu.b r5, r5
    mov.w @(152, gbr), r0
    mov r5, r10
    mov.l .L_sectors_between_0603E310, r1
    jsr @r1
    mov.w r0, @(154, gbr)
    mov.l @(4, r13), r4
    mov.l r0, @-r15
    mov.l .L_quick_distance_0603E314, r0
    jsr @r0
    mov.l @(8, r13), r5
    mov r6, r5
    mov.l @r15+, r4
    mov.l @(16, r13), r1
    mov r10, r6
    mov.l @(12, r13), r8
    tst r1, r1
    bf .L_0603E21E
    mov.l .L_ai_car_detail_0603E318, r0
    jsr @r0
    mov.l @(0, r13), r7
    bra .L_0603E230
    mov.b r0, @(152, gbr)
.L_0603E214:
    mov.l @r15+, r0
    sub r0, r15
    lds.l @r15+, pr
    rts
    nop
.L_0603E21E:
    mov.l .L_pool_0603E31C, r0
    mov.b @(r0, r6), r6
    tst r6, r6
    bt/s .L_0603E22E
    mov #0x0, r0
    mov.l .L_ai_car_detail_by_distance_0603E320, r0
    jsr @r0
    mov r5, r4
.L_0603E22E:
    mov.b r0, @(152, gbr)
.L_0603E230:
    mov #0x0, r6
    mov.l .L_pool_0603E2E8, r4
    mov.b @(r0, r4), r5
    /* with the arcade's AI more cars are close: the slave, idle while the master draws the player's car, draws five
     * in eight: of each detail the master has the first, the fourth, the seventh and so on */
    mov.l .L_arcade_ai_split, r1
    mov.b @r1, r1
    tst r1, r1
    bt .L_ai_split_in_two
    mov r5, r1
    add #0x1, r5
    mov.b r5, @(r0, r4)
    mov r1, r5  /* 3 x its place, by 8: 0 to 2 the master's */
    shll r5
    add r5, r1
    mov #0x7, r5
    and r5, r1
    mov #0x3, r5
    cmp/ge r5, r1
    bra .L_ai_split_done
    movt r6
.L_ai_split_in_two:
    tst r5, r5
    bt .L_0603E23C
    add #0x1, r6
.L_0603E23C:
    not r5, r5
    mov.b r5, @(r0, r4)
.L_ai_split_done:
    cmp/eq #0x2, r0
    bf .L_0603E248
    bsr ai_wheels_turn
    nop
.L_0603E248:
    mov r6, r0
    mov.l .L_pool_0603E324, r4
    mov.b r0, @(193, gbr)
    mov.w @r4+, r1
    mov.w @r4, r2
    cmp/eq r1, r10
    bf .L_0603E25C
    mov.l .L_pool_0603E328, r0
    bra .L_0603E262
    nop
.L_0603E25C:
    cmp/eq r2, r10
    bf .L_0603E264
    mov.l .L_pool_0603E32C, r0
.L_0603E262:
    mov.l r0, @(168, gbr)
.L_0603E264:
    mov.l .L_ai_car_sounds_0603E330, r0
    jsr @r0
    mov r14, r4
    mov.b @(159, gbr), r0
    mov.l @(20, r13), r5
    tst r0, r0
    mov.b @(149, gbr), r0
    bf .L_0603E27C
    add #-0x1, r0
    cmp/gt r5, r0
    bf .L_0603E2BE
    mov.b r0, @(159, gbr)
.L_0603E27C:
    mov.b @(152, gbr), r0
    cmp/eq #0x1, r0
    bf .L_0603E2BE
    tst r11, r11
    bt .L_0603E290
    mov.w .L_wpool_0603E2E2, r4
    mov.l @(132, gbr), r0
    add r11, r4
    bra .L_0603E2A4
    mov.l r0, @r4
.L_0603E290:
    mov.l .L_pool_0603E2F8, r4
    mov.l .L_AI_CAR_COUNT_0603E2F4, r5
    mov.l @r4, r0
    mov.b @r5, r1
    dt r1
    bt .L_0603E2A4
    mov #0x40, r1
    shll2 r1
    add r1, r0
    mov.l r0, @r4
.L_0603E2A4:
    mov.l .L_AI_CAR_COUNT_0603E2F4, r4
    mov.l .L_pool_0603E334, r5
    mov.l .L_pool_0603E2EC, r6
    mov.b @r4, r0
    mov.b @r5, r1
    add #-0x1, r0
    add r1, r6
    add #0x1, r1
    mov.b r1, @r5
    mov.b r0, @r4
    mov.b @(158, gbr), r0
    bra .L_0603E2C0
    mov.b r0, @r6
.L_0603E2BE:
    mov r14, r11
.L_0603E2C0:
    mov.l @(132, gbr), r0
    dt r12
    bf/s .L_0603E1D0
    mov r0, r14
    /* == Ultimate: arcade_ai == */
    mov.l .L_pool_arcade_ai_tick, r0
    jsr @r0
    nop
    mov.l .L_ai_cars_slave_0603E338, r4
    mov.l .L_pool_0603E33C, r0
    jsr @r0
    nop
    bsr ai_cars_master
    nop
    mov.l @r15+, r0
    sub r0, r15
    lds.l @r15+, pr
    rts
    nop
.L_CAR_SECTOR_0603E2DE:
    .2byte CAR_SECTOR
.L_CAR_BLOCK_NUMBER_0603E2E0:
    .2byte CAR_BLOCK_NUMBER
.L_wpool_0603E2E2:
    .2byte 0x0084
    .balign 4
.L_pool_0603E2E4:
    .4byte 0xFFFFFFE8
.L_pool_0603E2E8:
    .4byte AI_DETAIL_TURN
.L_arcade_ai_split:
    .4byte ARCADE_AI + 14  /* 1 in a race with the arcade's */
.L_pool_0603E2EC:
    .4byte AI_CARS_ORDER
.L_ai_cars_order_step_0603E2F0:
    .4byte ai_cars_order_step
.L_AI_CAR_COUNT_0603E2F4:
    .4byte AI_CAR_COUNT
.L_pool_0603E2F8:
    .4byte AI_CARS_FIRST
.L_COURSE_0603E2FC:
    .4byte COURSE
.L_CARS_0603E300:
    .4byte CARS
.L_pool_0603E304:
    .4byte LAP_SECTORS
.L_pool_0603E308:
    .4byte AUTOPILOT_ON
.L_RACE_LAPS_0603E30C:
    .4byte RACE_LAPS
.L_sectors_between_0603E310:
    .4byte sectors_between
.L_quick_distance_0603E314:
    .4byte quick_distance
.L_ai_car_detail_0603E318:
    .4byte ai_car_detail
.L_pool_0603E31C:
    .4byte SECTORS_DRAWN
.L_ai_car_detail_by_distance_0603E320:
    .4byte ai_car_detail_by_distance
.L_pool_0603E324:
    .4byte AI_GROUND_SECTORS
.L_pool_0603E328:
    .4byte GROUND_UPPER
.L_pool_0603E32C:
    .4byte GROUND
.L_ai_car_sounds_0603E330:
    .4byte ai_car_sounds
.L_pool_0603E334:
    .4byte AI_CARS_DONE
.L_ai_cars_slave_0603E338:
    .4byte ai_cars_slave
.L_pool_0603E33C:
    .4byte ai_early_start_slave  /* starts the slave; src/race/ai/ai_early.s */
.L_pool_arcade_ai_tick:
    .4byte arcade_ai_tick
.L_pool_arcade_unlean:
    .4byte arcade_unlean_cars
