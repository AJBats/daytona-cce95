/* ai_car_detail_for: CCE's 0603E0BA-0603E14B
 * r0 = how closely a computer's car must be run for one player: ai_car_detail for it. */
    .global ai_car_detail_for
ai_car_detail_for:
    sts.l pr, @-r15
    mov.l @(136, gbr), r0
    mov.l @(12, r13), r4
    mov r0, r5
    mov.w @(128, gbr), r0
    mov.b @(r0, r5), r5
    extu.b r5, r5
    mov.l .L_sectors_between_0603E140, r1
    jsr @r1
    mov r5, r10
    mov.l @(4, r13), r4
    mov.l r0, @-r15
    mov.l .L_quick_distance_0603E144, r0
    jsr @r0
    mov.l @(8, r13), r5
    mov r6, r5
    mov.l @r15+, r4
    mov r10, r6
    mov.l @(12, r13), r8
    lds.l @r15+, pr
    mov.l .L_ai_car_detail_0603E148, r0
    jmp @r0
    mov.l @(0, r13), r7
.L_wpool_0603E0E8:
    .2byte 0x01A4
.L_wpool_0603E0EA:
    .2byte 0x0192
.L_wpool_0603E0EC:
    .2byte 0x01D8
.L_wpool_0603E0EE:
    .2byte 0x0084
    .balign 4
.L_COURSE_0603E0F0:
    .4byte COURSE
.L_pool_0603E0F4:
    .4byte LAP_SECTORS
.L_pool_0603E0F8:
    .4byte AUTOPILOT_ON
.L_RACE_LAPS_0603E0FC:
    .4byte RACE_LAPS
.L_pool_0603E100:
    .4byte 0xFFFFFFD0
.L_pool_0603E104:
    .4byte AI_DETAIL_TURN
.L_pool_0603E108:
    .4byte AI_CARS_ORDER
.L_ai_cars_order_step_0603E10C:
    .4byte ai_cars_order_step
.L_AI_CAR_COUNT_0603E110:
    .4byte AI_CAR_COUNT
.L_pool_0603E114:
    .4byte AI_CARS_FIRST
.L_CARS_0603E118:
    .4byte CARS
.L_pool_0603E11C:
    .4byte SHARED_LINK_PLAYER
.L_pool_0603E120:
    .4byte DAT_0604FE5C
.L_pool_0603E124:
    .4byte AI_GROUND_SECTORS
.L_pool_0603E128:
    .4byte GROUND_UPPER
.L_pool_0603E12C:
    .4byte GROUND
.L_ai_car_sounds_two_player_0603E130:
    .4byte ai_car_sounds_two_player
.L_pool_0603E134:
    .4byte AI_CARS_DONE
.L_ai_cars_slave_0603E138:
    .4byte ai_cars_slave
.L_pool_0603E13C:
    .4byte main_run_on_slave
.L_sectors_between_0603E140:
    .4byte sectors_between
.L_quick_distance_0603E144:
    .4byte quick_distance
.L_ai_car_detail_0603E148:
    .4byte ai_car_detail
    /* == Ultimate: arcade_ai == */
.L_pool_arcade_unlean_two:
    .4byte arcade_unlean_cars
