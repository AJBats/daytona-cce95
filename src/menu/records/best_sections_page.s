/* best_sections_page: CCE's 060338C6-06033BED
 * Time attack's second page: the section times of the best lap, then the best time of each section
 * with car and gearbox, and their sum. */
    .global best_sections_page
best_sections_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x0, r10
    mov.l .L_pool_0603393C, r4
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x1C, r15
    mov.w .L_wpool_0603391C, r11
    mov.l r10, @(20, r15)
    mov.w @(2, r4), r0
    extu.w r0, r5
    mov.w .L_wpool_0603391E, r12
    mov.l .L_pool_06033940, r13
    mov.l .L_records_window_bottom_06033944, r14
    mov.l .L_sections_page_step_06033924, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bf .L_060338F6
    bra .L_06033BDA
    nop
.L_060338F6:
    cmp/eq #0x1, r0
    bt .L_06033948
    cmp/eq #0x2, r0
    bf .L_06033902
    bra .L_06033B36
    nop
.L_06033902:
    cmp/eq #0x3, r0
    bf .L_0603390A
    bra .L_06033B80
    nop
.L_0603390A:
    cmp/eq #0x4, r0
    bf .L_06033912
    bra .L_06033BCC
    nop
.L_06033912:
    bra .L_06033BDA
    nop
.L_wpool_06033916:
    .2byte 0x0400
.L_wpool_06033918:
    .2byte 0x0200
.L_wpool_0603391A:
    .2byte 0x0800
.L_wpool_0603391C:
    .2byte 0x0098
.L_wpool_0603391E:
    .2byte 0x01E0
    .balign 4
.L_pool_06033920:
    .4byte main_play_sound
.L_sections_page_step_06033924:
    .4byte sections_page_step
.L_replay_disc_ghost_06033928:
    .4byte replay_disc_ghost
.L_select_state_0603392C:
    .4byte select_state
.L_records_ticks_06033930:
    .4byte records_ticks
.L_start_fade_out_06033934:
    .4byte start_fade_out
.L_has_stored_lap_06033938:
    .4byte has_stored_lap
.L_pool_0603393C:
    .4byte main_pads
.L_pool_06033940:
    .4byte VDP2_WPEY1
.L_records_window_bottom_06033944:
    .4byte records_window_bottom
.L_06033948:
    bsr clear_records_list
    nop
    mov.w .L_wpool_06033A54, r6
    mov #0x0, r5
    mov.l .L_set_window_06033A58, r3
    mov r12, r7
    jsr @r3
    mov r5, r4
    mov.w r11, @r14
    mov.w @r14, r2
    mov.l .L_records_page_06033A5C, r3
    mov.w r2, @r13
    mov.b @r3, r2
    mov r10, r13
    mov.l .L_draw_time_06033A68, r11
    extu.b r2, r2
    mov.l .L_records_course_06033A60, r12
    mov r2, r1
    mov.l .L_pool_06033A6C, r14
    shll2 r2
    mov.b @r12, r0
    add r1, r2
    extu.b r0, r0
    add r0, r2
    mov.l r2, @r15
    mov r2, r8
    mov.l .L_pool_06033A64, r0
    mov r2, r1
    shll r8
    add r1, r8
    shll2 r8
    shll r8
    extu.b r8, r8
    add r0, r8
    bra .L_060339B2
    mov #0x50, r9
.L_06033990:
    mov.l r9, @-r15
    mov r14, r7
    mov r13, r6
    mov r13, r3
    shll r6
    add r3, r6
    add #0x1C, r6
    mov #0x1A, r5
    mov r13, r4
    shll2 r4
    mov r8, r3
    add #0x8, r3
    add r3, r4
    jsr @r11
    mov.l @r4, r4
    add #0x4, r15
    add #0x1, r13
.L_060339B2:
    mov.b @r12, r2
    mov.l .L_sections_a_course_06033A70, r0
    extu.b r2, r2
    mov.b @(r0, r2), r3
    extu.b r3, r3
    cmp/ge r3, r13
    bf .L_06033990
    mov.l .L_draw_picture_06033A74, r11
    mov #0x40, r3
    mov.l .L_pool_06033A7C, r4
    mov #0x4, r2
    mov.l .L_pool_06033A78, r12
    mov #0x23, r1
    mov.l r3, @-r15
    mov #0x18, r7
    mov.l r12, @-r15
    mov #0x31, r6
    mov.l r2, @-r15
    mov.l r1, @-r15
    jsr @r11
    mov r14, r5
    mov.l .L_records_course_06033A60, r3
    add #0x10, r15
    mov.l .L_pool_06033A80, r1
    mov #0x1C, r8
    mov.l r10, @(8, r15)
    mov r8, r10
    mov.l r3, @(24, r15)
    add #0x74, r10
    mov.l @r15, r2
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    shll2 r2
    exts.w r2, r2
    add r2, r1
    mov.l r1, @(4, r15)
    bra .L_06033ADE
    mov #0x3, r13
.L_06033A02:
    mov r14, r7
    mov.l r9, @-r15
    mov r8, r6
    mov.l @(12, r15), r4
    mov #0x3A, r5
    mov r4, r3
    shll r4
    add r3, r4
    shll2 r4
    exts.b r4, r4
    mov.l r4, @(20, r15)
    mov.l @(8, r15), r3
    add r3, r4
    mov.l r4, @(16, r15)
    mov.l .L_draw_lap_time_06033A84, r3
    jsr @r3
    mov.l @(8, r4), r4
    mov.l .L_draw_car_icon_06033A88, r3
    add #0x4, r15
    mov.l @(12, r15), r4
    mov r8, r7
    mov.b @(4, r4), r0
    mov #0x49, r6
    mov r14, r5
    jsr @r3
    mov r0, r4
    exts.w r8, r2
    mov.l r2, @r15
    mov.l @(12, r15), r3
    mov.b @(5, r3), r0
    tst r0, r0
    bf .L_06033A90
    mov #0x4F, r6
    mov.l .L_pool_06033A8C, r4
    mov.l r10, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r13, @-r15
    mov.l @(16, r15), r7
    bra .L_06033AA0
    mov r14, r5
.L_wpool_06033A54:
    .2byte 0x02BF
    .2byte 0xFFFF
    .balign 4
.L_set_window_06033A58:
    .4byte set_window
.L_records_page_06033A5C:
    .4byte records_page
.L_records_course_06033A60:
    .4byte records_course
.L_pool_06033A64:
    .4byte SHARED_LAP_RECORDS
.L_draw_time_06033A68:
    .4byte draw_time
.L_pool_06033A6C:
    .4byte MAP_NBG3
.L_sections_a_course_06033A70:
    .4byte sections_a_course
.L_draw_picture_06033A74:
    .4byte draw_picture
.L_pool_06033A78:
    .4byte CHARS_TEXT
.L_pool_06033A7C:
    .4byte REC_FASTEST_SECTION_MAP
.L_pool_06033A80:
    .4byte SHARED_SECTION_RECORDS
.L_draw_lap_time_06033A84:
    .4byte draw_lap_time
.L_draw_car_icon_06033A88:
    .4byte draw_car_icon
.L_pool_06033A8C:
    .4byte REC_AT_MAP
.L_06033A90:
    mov.l r10, @-r15
    mov #0x4F, r6
    mov.l .L_pool_06033BA8, r4
    mov r14, r5
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r13, @-r15
    mov.l @(16, r15), r7
.L_06033AA0:
    jsr @r11
    nop
    add #0x10, r15
    mov.l @(4, r15), r3
    mov.l @(16, r15), r2
    add r3, r2
    mov.b @(6, r2), r0
    tst r0, r0
    bt .L_06033AC8
    mov #0x2, r3
    mov.l .L_pool_06033BAC, r4
    mov #0x53, r6
    mov.l r10, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r7
    jsr @r11
    mov r14, r5
    add #0x10, r15
.L_06033AC8:
    mov.l @(4, r15), r3
    add #0x3, r8
    mov.l @(16, r15), r2
    add r3, r2
    mov.l @(8, r2), r3
    mov.l @(20, r15), r1
    add r3, r1
    mov.l r1, @(20, r15)
    mov.l @(8, r15), r3
    add #0x1, r3
    mov.l r3, @(8, r15)
.L_06033ADE:
    mov.l @(24, r15), r2
    mov.l .L_sections_a_course_06033BB0, r0
    mov.b @r2, r3
    extu.b r3, r3
    mov.b @(r0, r3), r2
    mov.l @(8, r15), r3
    extu.b r2, r2
    cmp/ge r2, r3
    bf .L_06033A02
    mov.w .L_wpool_06033B9C, r1
    mov #0x8, r3
    mov.l .L_pool_06033BB4, r4
    mov #0x29, r7
    mov.l r1, @-r15
    mov #0x31, r6
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r3, @-r15
    jsr @r11
    mov r14, r5
    mov r14, r7
    mov.l .L_draw_lap_time_06033BB8, r3
    mov #0x29, r6
    mov.w .L_wpool_06033B9C, r2
    mov.l r2, @-r15
    mov.l @(40, r15), r4
    jsr @r3
    mov #0x3A, r5
    mov #0x2, r3
    mov.l .L_pool_06033BBC, r4
    mov #0x15, r1
    mov.w .L_wpool_06033B9E, r2
    mov #0x2F, r7
    mov.l r2, @-r15
    mov #0x31, r6
    mov.l r12, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    jsr @r11
    mov r14, r5
    add #0x24, r15
    mov.l .L_sections_page_step_06033BC0, r3
    bra .L_06033BDA
    mov.b r13, @r3
.L_06033B36:
    mov.w .L_wpool_06033BA0, r1
    tst r1, r5
    bt .L_06033B5A
    mov.l .L_pool_06033BC4, r2
    mov #0x0, r6
    mov #0x1, r5
    jsr @r2
    mov r6, r4
    mov.w r11, @r14
    mov.w @r14, r3
    bsr clear_records_list
    mov.w r3, @r13
    bsr draw_time_attack_records
    nop
    mov #0x4, r2
    mov.l .L_sections_page_step_06033BC0, r1
    bra .L_06033BDA
    mov.b r2, @r1
.L_06033B5A:
    mov.w @r4, r5
    mov.w .L_wpool_06033BA2, r2
    extu.w r5, r5
    tst r5, r2
    bf .L_06033B6A
    mov.w .L_wpool_06033BA4, r3
    tst r5, r3
    bt .L_06033BDA
.L_06033B6A:
    mov.w r11, @r14
    mov.w @r14, r3
    bsr clear_records
    mov.w r3, @r13
    bsr clear_records_list
    nop
    mov.l .L_records_still_ticks_06033BC8, r2
    mov.l .L_sections_page_step_06033BC0, r3
    mov.l r10, @r2
    bra .L_06033BDA
    mov.b r10, @r3
.L_06033B80:
    mov.w @r14, r1
    add #0xC, r1
    mov.w r1, @r14
    mov.w @r14, r2
    extu.w r2, r2
    cmp/gt r12, r2
    bf .L_06033B96
    mov #0x2, r2
    mov.l .L_sections_page_step_06033BC0, r1
    mov.w r12, @r14
    mov.b r2, @r1
.L_06033B96:
    mov.w @r14, r3
    bra .L_06033BDA
    mov.w r3, @r13
.L_wpool_06033B9C:
    .2byte 0x0080
.L_wpool_06033B9E:
    .2byte 0x00E0
.L_wpool_06033BA0:
    .2byte 0x0400
.L_wpool_06033BA2:
    .2byte 0x1000
.L_wpool_06033BA4:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_pool_06033BA8:
    .4byte REC_MT_MAP
.L_pool_06033BAC:
    .4byte REC_MIRROR_MARK_MAP
.L_sections_a_course_06033BB0:
    .4byte sections_a_course
.L_pool_06033BB4:
    .4byte REC_TOTAL_MAP
.L_draw_lap_time_06033BB8:
    .4byte draw_lap_time
.L_pool_06033BBC:
    .4byte REC_PRESS_A_BACK_MAP
.L_sections_page_step_06033BC0:
    .4byte sections_page_step
.L_pool_06033BC4:
    .4byte main_play_sound
.L_records_still_ticks_06033BC8:
    .4byte records_still_ticks
.L_06033BCC:
    mov.l .L_records_table_step_now_06033DEC, r2
    mov #0x1, r1
    mov.l .L_sections_page_step_06033DF0, r0
    mov.b r1, @r2
    mov.b r10, @r0
    mov.l .L_select_substep_06033DF4, r3
    mov.b r10, @r3
.L_06033BDA:
    add #0x1C, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
