/* quick_distance: CCE's 0603FC10-0603FC6F
 * r6 = roughly how far the car in r14 is from (r4, r5): the longer side and a quarter of the
 * shorter. */
    .global quick_distance
quick_distance:
    mov.l @(0, r14), r6
    mov.l @(8, r14), r7
    sub r4, r6
    cmp/pz r6
    bt .L_0603FC1C
    neg r6, r6
.L_0603FC1C:
    sub r5, r7
    cmp/pz r7
    bt .L_0603FC24
    neg r7, r7
.L_0603FC24:
    cmp/gt r6, r7
    bt .L_0603FC2E
    shlr2 r7
    rts
    add r7, r6
.L_0603FC2E:
    shlr2 r6
    rts
    add r7, r6
.L_wpool_0603FC34:
    .2byte 0x01A4
.L_wpool_0603FC36:
    .2byte 0x0000
    .balign 4
.L_ai_cars_step_0603FC38:
    .4byte ai_early_task_step  /* ai_cars_step, or what ai_early.s left of it */
.L_ai_cars_step_two_player_0603FC3C:
    .4byte tween_ai_cars_step_two_player  /* ai_cars_step_two_player, with the cars noted for 50 Hz */
.L_pool_0603FC40:
    .4byte AI_CARS_DONE
.L_AI_CAR_COUNT_0603FC44:
    .4byte AI_CAR_COUNT
.L_pool_0603FC48:
    .4byte AI_CARS_FIRST
.L_pool_0603FC4C:
    .4byte 0x000A0000
.L_pool_0603FC50:
    .4byte 0x00340000
.L_ai_car_detail_0603FC54:
    .4byte ai_car_detail
.L_pool_0603FC58:
    .4byte 0x00000008
.L_pool_0603FC5C:
    .4byte SECTOR_MAP_FILE
.L_COURSE_0603FC60:
    .4byte COURSE
.L_pool_0603FC64:
    .4byte DAT_06050230
.L_pool_0603FC68:
    .4byte 0x00190000
.L_pool_0603FC6C:
    .4byte LAP_SECTORS
