/* results_screen_start: CCE's 06032E44-060330AF
 * Shows a race's result: time, best lap and place; and notes a first place won on this course at
 * this level. */
    .global results_screen_start
results_screen_start:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l .L_START_PAUSES_06032F44, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.b r4, @r3
    mov.l .L_pool_06032F48, r2
    mov.l .L_hud_off_06032F4C, r1
    jsr @r1
    mov.b r4, @r2
    mov.l .L_pool_06032F50, r3
    jsr @r3
    nop
    mov.l .L_pool_06032F54, r5
    mov.l .L_pool_06032F58, r4
    mov.l .L_pool_06032F5C, r2
    jsr @r2
    nop
    /* == Ultimate: game_over_letters == */
    /* All that comes from the disc comes before the page shows */
    mov.l .L_results_sounds_at, r2
    jsr @r2
    nop
    mov #0x4, r7
    mov.l .L_pool_06032F68, r5
    mov.l .L_SCENE_TICKS_06032F60, r4
    mov.l .L_put_tiles_06032F64, r14
    mov.w @r4, r3
    add #0x1, r3
    mov.w r3, @r4
    mov.l .L_pool_06032F6C, r4
    jsr @r14
    mov #0x19, r6
    mov #0x2, r7
    mov.l .L_pool_06032F70, r5
    mov.l .L_pool_06032F74, r4
    jsr @r14
    mov #0xC, r6
    mov.l .L_pool_06032F78, r6
    mov.l .L_pool_06032F7C, r5
    mov.l .L_PLAYER_RECORD_06032F80, r3
    mov.l @r3, r4
    mov.l .L_draw_medium_time_06032F84, r2
    jsr @r2
    mov.l @(28, r4), r4
    mov #0x2, r7
    mov.l .L_pool_06032F88, r5
    mov.l .L_pool_06032F8C, r4
    jsr @r14
    mov #0xA, r6
    mov.l .L_pool_06032F90, r6
    mov.l .L_pool_06032F7C, r5
    mov.l .L_PLAYER_RECORD_06032F80, r3
    mov.l @r3, r4
    mov.l .L_draw_medium_time_06032F84, r2
    jsr @r2
    mov.l @(36, r4), r4
    mov.l .L_pool_06032F94, r5
    mov.l .L_RACE_PLACE_06032F98, r11
    mov.b @r11, r12
    mov.l .L_pool_06032F9C, r3
    extu.b r12, r12
    extu.w r12, r1
    jsr @r3
    mov #0xA, r0
    mov r0, r13
    tst r13, r13
    bt .L_06032EE0
    mov.l .L_pool_06032FA0, r3
    mov #0x8, r7
    mov #0x7, r6
    mov #0x38, r4
    mul.l r4, r13
    sts macl, r4
    shll r4
    jsr @r14
    add r3, r4
    mov.l .L_pool_06032FA4, r13
    bra .L_06032EE2
    nop
.L_06032EE0:
    mov.l .L_pool_06032FA8, r13
.L_06032EE2:
    mov #0xA, r0
    mov.l .L_divide_long_06032FAC, r3
    jsr @r3
    extu.w r12, r1
    mov r0, r12
    mov.l .L_pool_06032FA0, r2
    mov #0x8, r7
    mov #0x7, r6
    mov r13, r5
    extu.w r12, r4
    mov #0x38, r3
    mul.l r3, r4
    sts macl, r4
    shll r4
    jsr @r14
    add r2, r4
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bt/s .L_06032F30
    mov #0x5, r5
    cmp/eq #0x2, r0
    bt .L_06032F36
    cmp/eq #0x3, r0
    bt .L_06032F3C
    cmp/eq #0x15, r0
    bt .L_06032F30
    cmp/eq #0x16, r0
    bt .L_06032F36
    cmp/eq #0x17, r0
    bt .L_06032F3C
    cmp/eq #0x1F, r0
    bt .L_06032F30
    cmp/eq #0x20, r0
    bt .L_06032F36
    cmp/eq #0x21, r0
    bt .L_06032F3C
    bra .L_06032FBC
    nop
.L_06032F30:
    mov.l .L_pool_06032FB0, r4
    bra .L_06032FBE
    nop
.L_06032F36:
    mov.l .L_pool_06032FB4, r4
    bra .L_06032FC0
    mov #0x7, r12
.L_06032F3C:
    mov.l .L_pool_06032FB8, r4
    bra .L_06032FC0
    mov #0x6, r12
.L_wpool_06032F42:
    .2byte 0xFFFF
    .balign 4
.L_START_PAUSES_06032F44:
    .4byte START_PAUSES
.L_pool_06032F48:
    .4byte RESULTS_STEP
.L_hud_off_06032F4C:
    .4byte hud_off
.L_pool_06032F50:
    .4byte main_tasks_init
.L_pool_06032F54:
    .4byte SCREEN_FILE
.L_pool_06032F58:
    .4byte result_bin_name
.L_pool_06032F5C:
    .4byte main_load_blocks
.L_SCENE_TICKS_06032F60:
    .4byte SCENE_TICKS
.L_put_tiles_06032F64:
    .4byte put_tiles
.L_pool_06032F68:
    .4byte HUD_SCREEN + 2*0x80 + 10*2
.L_pool_06032F6C:
    .4byte RESULT_RESULTS
.L_pool_06032F70:
    .4byte HUD_SCREEN + 22*0x80 + 9*2
.L_pool_06032F74:
    .4byte RESULT_TOTAL_TIME
.L_pool_06032F78:
    .4byte HUD_SCREEN + 24*0x80 + 11*2
.L_pool_06032F7C:
    .4byte RESULT_DIGITS
.L_PLAYER_RECORD_06032F80:
    .4byte PLAYER_RECORD
.L_draw_medium_time_06032F84:
    .4byte draw_medium_time
.L_pool_06032F88:
    .4byte HUD_SCREEN + 22*0x80 + 24*2
.L_pool_06032F8C:
    .4byte RESULT_BEST_LAP
.L_pool_06032F90:
    .4byte HUD_SCREEN + 24*0x80 + 24*2
.L_pool_06032F94:
    .4byte HUD_SCREEN + 7*0x80 + 13*2
.L_RACE_PLACE_06032F98:
    .4byte RACE_PLACE
.L_pool_06032F9C:
    .4byte main_divide_long
.L_pool_06032FA0:
    .4byte RESULT_PLACE_DIGITS
.L_pool_06032FA4:
    .4byte HUD_SCREEN + 7*0x80 + 20*2
.L_pool_06032FA8:
    .4byte HUD_SCREEN + 7*0x80 + 16*2
.L_divide_long_06032FAC:
    .4byte divide_long
.L_pool_06032FB0:
    .4byte RESULT_ST
.L_pool_06032FB4:
    .4byte RESULT_ND
.L_pool_06032FB8:
    .4byte RESULT_RD
.L_06032FBC:
    mov.l .L_pool_06033084, r4
.L_06032FBE:
    mov r5, r12
.L_06032FC0:
    mov.w .L_wpool_06033080, r3
    mov #0x4, r7
    add r3, r13
    extu.w r12, r6
    jsr @r14
    mov r13, r5
    bsr save_result
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06033064
    mov.l .L_pool_06033088, r4
    mov #0x1, r5
    mov.l .L_pool_0603308C, r2
    mov.b @r2, r7
    mov.l .L_COURSE_06033090, r3
    mov.b @r3, r1
    mov.l .L_shift_left_06033094, r2
    extu.b r1, r1
    jsr @r2
    mov r5, r0
    mov r0, r6
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_06033002
    cmp/eq #0x1, r0
    bt .L_06033018
    cmp/eq #0x2, r0
    bt .L_06033042
    bra .L_06033064
    nop
.L_06033002:
    cmp/ge r5, r7
    bf .L_06033018
    mov.l .L_pool_06033098, r7
    mov.b @r7, r2
    or r6, r2
    mov.b r2, @r7
    mov.b @r7, r0
    extu.b r0, r0
    cmp/eq #0x1F, r0
    bf .L_06033018
    mov.b r5, @r4
.L_06033018:
    mov.l .L_pool_0603308C, r3
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bf .L_06033064
    mov.l .L_pool_0603309C, r6
    mov.l .L_COURSE_06033090, r2
    mov.l .L_shift_left_06033094, r3
    mov.b @r2, r1
    extu.b r1, r1
    jsr @r3
    mov r5, r0
    mov.b @r6, r1
    or r0, r1
    mov.b r1, @r6
    mov.b @r6, r0
    extu.b r0, r0
    cmp/eq #0x1F, r0
    bf .L_06033064
    mov #0x2, r1
    bra .L_06033064
    mov.b r1, @r4
.L_06033042:
    mov.l .L_pool_060330A0, r0
    mov.b @r0, r0
    cmp/eq #0x9, r0
    bf .L_06033064
    mov #0x1, r1
    cmp/ge r1, r7
    bf .L_06033064
    mov.l .L_pool_060330A4, r5
    mov.b @r5, r3
    or r6, r3
    mov.b r3, @r5
    mov.b @r5, r0
    extu.b r0, r0
    cmp/eq #0x1F, r0
    bf .L_06033064
    mov #0x3, r2
    mov.b r2, @r4
.L_06033064:
    mov #0x4, r6
    lds.l @r15+, macl
    mov #0x0, r5
    mov.l .L_pool_060330AC, r3
    mov r5, r4
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06033080:
    .2byte 0x020E
.L_wpool_06033082:
    .2byte 0xFFFF
    .balign 4
.L_pool_06033084:
    .4byte RESULT_TH
.L_pool_06033088:
    .4byte SHARED_CARS_OPEN
.L_pool_0603308C:
    .4byte SHARED_SKILL
.L_COURSE_06033090:
    .4byte COURSE
.L_shift_left_06033094:
    .4byte shift_left
.L_pool_06033098:
    .4byte SHARED_WON_SKILL_1
.L_pool_0603309C:
    .4byte SHARED_WON_SKILL_2
.L_pool_060330A0:
    .4byte SHARED_CAR_1
.L_pool_060330A4:
    .4byte SHARED_WON_CAR_9
.L_results_sounds_at:
    .4byte results_sounds
.L_pool_060330AC:
    .4byte main_start_song
