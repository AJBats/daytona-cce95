/* race_times_step: CCE's 06029186-06029383
 * The page with the race's own times: total, laps and place, or, where 002FC235 is 1 (a mode
 * without a place among the records), the best lap and its section times. Then it takes the answer
 * about a replay, in the first case only. Returns 1 when the player goes on. */
    .global race_times_step
race_times_step:
    tst r4, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_pool_06029274, r5
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov r13, r9
    mov.l .L_times_state_06029278, r12
    sts.l pr, @-r15
    mov.w @(2, r5), r0
    bt/s .L_060291A8
    extu.w r0, r5
    mov.b r13, @r12
.L_060291A8:
    mov.l .L_pool_0602927C, r4
    mov #0x3, r8
    mov.l .L_replay_chosen_06029280, r14
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_060291C6
    mov #0x1, r10
    cmp/eq #0x1, r0
    bt .L_06029298
    cmp/eq #0x2, r0
    bf .L_060291C2
    bra .L_06029352
    nop
.L_060291C2:
    bra .L_06029354
    nop
.L_060291C6:
    mov.b r10, @r14
    mov.b @(1, r4), r0
    cmp/eq #0x1, r0
    bt .L_06029212
    bsr draw_race_total
    nop
    bsr draw_race_laps
    nop
    bsr draw_first_record
    nop
    mov.l .L_pool_06029284, r3
    mov.l .L_pool_06029288, r0
    mov.w @r3, r2
    mov.w @r0, r1
    cmp/hi r1, r2
    bt .L_060291EE
    mov.l .L_pool_0602928C, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_0602923A
.L_060291EE:
    mov #0x10, r3
    mov.l .L_pool_06029254, r2
    mov #0xE, r1
    mov.l .L_pool_06029268, r5
    mov #0x2D, r7
    mov.l .L_pool_06029290, r4
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r8, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_06029260, r3
    jsr @r3
    mov #0x3E, r6
    add #0x10, r15
    bsr draw_replay_choice
    mov.b @r14, r4
    bra .L_0602923A
    nop
.L_06029212:
    bsr draw_race_best_lap
    nop
    bsr draw_race_sections
    nop
    bsr draw_best_sections
    nop
    mov #0x60, r3
    mov.l .L_pool_06029254, r2
    mov #0xE, r1
    mov.l .L_pool_06029268, r5
    mov #0x18, r7
    mov.l .L_pool_06029294, r4
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r8, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_06029260, r3
    jsr @r3
    mov #0x25, r6
    add #0x10, r15
.L_0602923A:
    bsr draw_best_lap
    nop
    bra .L_06029354
    mov.b r10, @r12
    .2byte 0xFFFF
    .balign 4
.L_pool_06029244:
    .4byte MAP_NBG3
.L_draw_text_06029248:
    .4byte draw_text
.L_draw_time_0602924C:
    .4byte draw_time
.L_draw_car_icon_06029250:
    .4byte draw_car_icon
.L_pool_06029254:
    .4byte CHARS_TEXT
.L_pool_06029258:
    .4byte NAMED_AT_MAP
.L_pool_0602925C:
    .4byte NAMED_MT_MAP
.L_draw_picture_06029260:
    .4byte draw_picture
.L_pool_06029264:
    .4byte NAMED_R_MAP
.L_pool_06029268:
    .4byte MAP_NBG2
.L_pool_0602926C:
    .4byte NAMED_YES_MAP
.L_pool_06029270:
    .4byte NAMED_NO_MAP
.L_pool_06029274:
    .4byte main_pads
.L_times_state_06029278:
    .4byte times_state
.L_pool_0602927C:
    .4byte SHARED_ARCADE_TYPE
.L_replay_chosen_06029280:
    .4byte replay_chosen
.L_pool_06029284:
    .4byte SHARED_LAPS_DONE
.L_pool_06029288:
    .4byte SHARED_RACE_LAPS
.L_pool_0602928C:
    .4byte main_is_replay
.L_pool_06029290:
    .4byte NAMED_REPLAY_MAP
.L_pool_06029294:
    .4byte NAMED_SECTION_LAP_MAP
.L_06029298:
    mov.l .L_pool_06029370, r11
    mov.w .L_wpool_06029368, r7
    mov.w .L_wpool_0602936A, r6
    and r5, r7
    mov.b @(1, r4), r0
    cmp/eq #0x1, r0
    bt/s .L_06029334
    and r5, r6
    mov.l .L_pool_06029374, r2
    mov.w @r2, r3
    mov.l .L_pool_06029378, r0
    mov.w @r0, r1
    cmp/hi r1, r3
    bf .L_06029334
    mov.w .L_wpool_0602936C, r2
    tst r5, r2
    bt/s .L_060292D2
    mov.b @r14, r4
    tst r4, r4
    bf .L_060292C8
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
.L_060292C8:
    mov.b r10, @r14
    bsr draw_replay_choice
    mov r10, r4
    bra .L_06029354
    nop
.L_060292D2:
    mov.l .L_pool_0602937C, r3
    tst r5, r3
    bt .L_060292EA
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06029318
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
    bra .L_06029318
    nop
.L_060292EA:
    tst r7, r7
    bf .L_060292F4
    mov.w .L_wpool_0602936E, r3
    tst r3, r5
    bt .L_06029306
.L_060292F4:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r11
    mov #0x0, r4
    mov.l .L_colour_cycle_speed_06029380, r3
    mov #0x2, r2
    mov.l r8, @r3
    bra .L_06029354
    mov.b r2, @r12
.L_06029306:
    tst r6, r6
    bt .L_06029354
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06029322
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
.L_06029318:
    mov.b r13, @r14
    bsr draw_replay_choice
    mov r13, r4
    bra .L_06029354
    nop
.L_06029322:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r11
    mov r6, r4
    mov #0x2, r3
    mov.l .L_colour_cycle_speed_06029380, r2
    mov.l r8, @r2
    bra .L_06029354
    mov.b r3, @r12
.L_06029334:
    tst r7, r7
    bf .L_06029342
    mov.w .L_wpool_0602936E, r2
    tst r2, r5
    bf .L_06029342
    tst r6, r6
    bt .L_06029354
.L_06029342:
    mov #0x3, r6
    mov.b r13, @r14
    mov #0x1, r5
    jsr @r11
    mov #0x0, r4
    mov #0x2, r3
    bra .L_06029354
    mov.b r3, @r12
.L_06029352:
    mov r10, r9
.L_06029354:
    lds.l @r15+, pr
    mov r9, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06029368:
    .2byte 0x0400
.L_wpool_0602936A:
    .2byte 0x0100
.L_wpool_0602936C:
    .2byte 0x4000
.L_wpool_0602936E:
    .2byte 0x0200
    .balign 4
.L_pool_06029370:
    .4byte main_play_sound
.L_pool_06029374:
    .4byte SHARED_LAPS_DONE
.L_pool_06029378:
    .4byte SHARED_RACE_LAPS
.L_pool_0602937C:
    .4byte 0x00008000
.L_colour_cycle_speed_06029380:
    .4byte colour_cycle_speed
