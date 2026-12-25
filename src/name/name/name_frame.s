/* name_frame: CCE's 06028000-060283BF
 * The name entry program's step, called by the main program, by name_state: sets up and ranks the
 * last race (0), initials (1), puts the time in the records (2), the arcade list (3) or the race's
 * own times (6), saves (4), fades out (8), saves the lap to race against (9), and leaves (0A, 0D).
 * Returns 1 to go to the menu, 2 for the race's replay, 3 for another race. */
    .global name_frame
name_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x0, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r10, @r15
    bt .L_06028020
    mov.l .L_name_setup_06028048, r3
    jsr @r3
    nop
.L_06028020:
    mov.l .L_pool_0602804C, r9
    mov #0x1, r13
    mov.l .L_name_state_06028058, r14
    mov #0x55, r5
    mov.l .L_state_ticks_06028050, r11
    mov #0x6, r8
    mov.l .L_state_start_06028054, r12
    mov.l @r12, r4
    mov.b @r14, r0
    mov #0xE, r1
    cmp/hs r1, r0
    bf .L_0602803C
    bra .L_0602837A
    nop
.L_0602803C:
    shll r0
    mov r0, r1
    mova DAT_0602805C, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
    .balign 4
.L_base_06028048:
.L_name_setup_06028048:
    .4byte name_setup
.L_pool_0602804C:
    .4byte SHARED_NEW_PLACE
.L_state_ticks_06028050:
    .4byte state_ticks
.L_state_start_06028054:
    .4byte state_start
.L_name_state_06028058:
    .4byte name_state
    .balign 4
DAT_0602805C:
    .2byte .L_06028078 - .L_base_06028048
    .2byte .L_060281C4 - .L_base_06028048
    .2byte .L_060281D4 - .L_base_06028048
    .2byte .L_06028224 - .L_base_06028048
    .2byte .L_06028236 - .L_base_06028048
    .2byte .L_0602825E - .L_base_06028048
    .2byte .L_06028272 - .L_base_06028048
    .2byte .L_060282BC - .L_base_06028048
    .2byte .L_060282E4 - .L_base_06028048
    .2byte .L_0602830A - .L_base_06028048
    .2byte .L_06028316 - .L_base_06028048
    .2byte .L_0602837A - .L_base_06028048
    .2byte .L_0602837A - .L_base_06028048
    .2byte .L_06028336 - .L_base_06028048
.L_06028078:
    mov.l .L_draw_course_name_0602815C, r2
    jsr @r2
    nop
    mov.l .L_load_car_picture_06028160, r3
    jsr @r3
    nop
    mov.l .L_make_colour_ramps_06028164, r2
    jsr @r2
    nop
    mov.l .L_cycle_colours_06028168, r4
    mov.l .L_pool_0602816C, r3
    jsr @r3
    nop
    mov.l .L_colour_cycle_speed_06028170, r2
    mov.l .L_pool_06028174, r4
    mov.l r13, @r2
    mov.l .L_pool_06028178, r0
    mov.b @r0, r0
    mov.l .L_pool_0602817C, r3
    mov.b r0, @(4, r4)
    mov.b r0, @r3
    add #0x2, r3
    mov.l .L_pool_06028180, r0
    mov.b @r0, r0
    mov.l .L_pool_06028184, r2
    mov.b r0, @(5, r4)
    mov.b r0, @r2
    mov.l .L_pool_06028188, r1
    mov.b @r1, r0
    mov.b r0, @(6, r4)
    mov.b r0, @r3
    mov.l .L_pool_0602818C, r0
    mov.b @r0, r2
    tst r2, r2
    bt .L_060280D0
    mov.l .L_pool_06028190, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_060280CC
    mov #0x3, r2
    bra .L_060281AE
    mov.b r2, @r14
.L_060280CC:
    bra .L_060281AE
    mov.b r8, @r14
.L_060280D0:
    mov.l .L_pool_06028190, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060280DE
    mov.l .L_insert_best_sections_06028194, r2
    jsr @r2
    nop
.L_060280DE:
    mov.l .L_rank_last_race_06028198, r3
    jsr @r3
    nop
    mov.l .L_pool_0602819C, r2
    rotl r0
    mov.l .L_pool_06028190, r3
    subc r0, r0
    and #0x1, r0
    mov.b r0, @r2
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf/s .L_0602810E
    mov #0x14, r4
    mov.l .L_pool_060281A0, r0
    mov.b @r0, r0
    cmp/eq #0x1, r0
    bf .L_0602810E
    mov.b r4, @r9
    mov.l .L_pool_0602819C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bt .L_06028156
    bra .L_060281AE
    mov.b r8, @r14
.L_0602810E:
    mov.l .L_pool_060281A4, r2
    mov.l .L_pool_060281A8, r0
    mov.w @r2, r3
    mov.w @r0, r1
    cmp/hi r1, r3
    bf .L_0602814C
    mov.l .L_rank_last_race_06028198, r1
    jsr @r1
    nop
    and #0x1F, r0
    mov.b r0, @r9
    mov.b @r9, r0
    cmp/eq #0x14, r0
    bf .L_06028148
    mov.l r13, @r12
    mov.l .L_pool_06028190, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_0602813A
    mov #0x3, r1
    bra .L_0602813C
    mov.b r1, @r14
.L_0602813A:
    mov.b r8, @r14
.L_0602813C:
    mov.l .L_pool_0602819C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060281AE
    bra .L_060281AE
    mov.b r13, @r14
.L_06028148:
    bra .L_060281AE
    mov.b r13, @r14
.L_0602814C:
    mov.b r4, @r9
    mov.l .L_pool_0602819C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060281AC
.L_06028156:
    bra .L_060281AE
    mov.b r13, @r14
    .2byte 0xFFFF
    .balign 4
.L_draw_course_name_0602815C:
    .4byte draw_course_name
.L_load_car_picture_06028160:
    .4byte load_car_picture
.L_make_colour_ramps_06028164:
    .4byte make_colour_ramps
.L_cycle_colours_06028168:
    .4byte cycle_colours
.L_pool_0602816C:
    .4byte main_add_vblank_routine
.L_colour_cycle_speed_06028170:
    .4byte colour_cycle_speed
.L_pool_06028174:
    .4byte SHARED_NEW_RECORD
.L_pool_06028178:
    .4byte SHARED_CAR_1
.L_pool_0602817C:
    .4byte SHARED_NEW_LAP + 0x4
.L_pool_06028180:
    .4byte SHARED_GEARBOX_1
.L_pool_06028184:
    .4byte SHARED_NEW_LAP + 0x5
.L_pool_06028188:
    .4byte SHARED_WENT_BACK
.L_pool_0602818C:
    .4byte main_is_replay
.L_pool_06028190:
    .4byte SHARED_MODE
.L_insert_best_sections_06028194:
    .4byte insert_best_sections
.L_rank_last_race_06028198:
    .4byte rank_last_race
.L_pool_0602819C:
    .4byte SHARED_NEW_LAP_IS
.L_pool_060281A0:
    .4byte SHARED_TIME_ATTACK_TYPE
.L_pool_060281A4:
    .4byte SHARED_LAPS_DONE
.L_pool_060281A8:
    .4byte SHARED_RACE_LAPS
.L_060281AC:
    mov.b r8, @r14
.L_060281AE:
    mov.l r13, @r12
    mov.l .L_fade_state_06028284, r3
    mov.b r10, @r3
    mov.w .L_wpool_06028280, r2
    mov.l .L_fade_level_06028288, r1
    mov.w r2, @r1
    mov.l .L_start_fade_in_0602828C, r2
    jsr @r2
    mov.w r10, @r11
    bra .L_0602837A
    nop
.L_060281C4:
    bsr enter_initials
    nop
    tst r0, r0
    bt .L_060281D0
    mov #0x2, r3
    mov.b r3, @r14
.L_060281D0:
    bra .L_0602837A
    mov.l r10, @r12
.L_060281D4:
    mov.b @r9, r0
    cmp/eq #0x14, r0
    bt .L_060281E0
    mov.l .L_insert_record_06028290, r2
    jsr @r2
    nop
.L_060281E0:
    mov.l .L_pool_06028294, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06028204
    mov.l .L_pool_06028298, r1
    mov.l .L_pool_0602829C, r2
    mov.l @r1, r0
    mov.l r0, @r2
    mov.l @(4, r1), r0
    mov.l r0, @(4, r2)
    mov.l @(8, r1), r0
    mov.l r0, @(8, r2)
    mov.l @(12, r1), r0
    mov.l r0, @(12, r2)
    mov.l @(16, r1), r0
    mov.l r0, @(16, r2)
    mov.l @(20, r1), r0
    mov.l r0, @(20, r2)
.L_06028204:
    mov.l .L_pool_060282A0, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_06028214
    mov #0x4, r3
    mov.b r3, @r14
    bra .L_060282FE
    mov.l r13, @r12
.L_06028214:
    mov.l .L_pool_060282A4, r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_06028220
    bra .L_0602822E
    mov #0x3, r3
.L_06028220:
    bra .L_060282FE
    mov.b r8, @r14
.L_06028224:
    bsr arcade_list_step
    nop
    tst r0, r0
    bt .L_06028232
    mov #0x4, r3
.L_0602822E:
    bra .L_060282FE
    mov.b r3, @r14
.L_06028232:
    bra .L_0602837A
    mov.l r10, @r12
.L_06028236:
    mov.l .L_store_records_060282A8, r2
    jsr @r2
    nop
    mov.l .L_write_save_060282AC, r3
    jsr @r3
    nop
    mov.l .L_pool_060282A0, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028258
    mov.l .L_start_fade_out_060282B0, r2
    jsr @r2
    nop
    mov #0xD, r3
    mov.b r3, @r14
    bra .L_060282FE
    mov.w r10, @r11
.L_06028258:
    mov #0x5, r1
    bra .L_060282FE
    mov.b r1, @r14
.L_0602825E:
    mov #0x8, r2
    mov.l .L_start_fade_out_060282B0, r3
    mov.b r2, @r14
    jsr @r3
    mov.w r10, @r11
    mov.l .L_pool_060282B4, r2
    jsr @r2
    nop
    bra .L_0602837A
    nop
.L_06028272:
    bsr race_times_step
    nop
    tst r0, r0
    bt .L_060282B8
    mov #0x4, r3
    bra .L_060282FE
    mov.b r3, @r14
.L_wpool_06028280:
    .2byte 0xFF01
    .2byte 0xFFFF
    .balign 4
.L_fade_state_06028284:
    .4byte fade_state
.L_fade_level_06028288:
    .4byte fade_level
.L_start_fade_in_0602828C:
    .4byte start_fade_in
.L_insert_record_06028290:
    .4byte insert_record
.L_pool_06028294:
    .4byte SHARED_NEW_LAP_IS
.L_pool_06028298:
    .4byte SHARED_NEW_LAP
.L_pool_0602829C:
    .4byte SHARED_TOP_LAP
.L_pool_060282A0:
    .4byte main_race_was_left
.L_pool_060282A4:
    .4byte SHARED_MODE
.L_store_records_060282A8:
    .4byte store_records
.L_write_save_060282AC:
    .4byte write_save
.L_start_fade_out_060282B0:
    .4byte start_fade_out
.L_pool_060282B4:
    .4byte main_fade_cd_out
.L_060282B8:
    bra .L_0602837A
    mov.l r10, @r12
.L_060282BC:
    mov.w @r11, r2
    add #0x1, r2
    mov.w r2, @r11
    mov.w @r11, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602837A
    mov.l .L_rank_last_race_06028398, r2
    jsr @r2
    nop
    and #0x1F, r0
    mov.b r0, @r9
    mov.b @r9, r0
    cmp/eq #0x14, r0
    bf .L_060282E0
    mov.l r13, @r12
    bra .L_0602837A
    mov.b r8, @r14
.L_060282E0:
    bra .L_0602837A
    mov.b r13, @r14
.L_060282E4:
    mov.w @r11, r2
    add #0x1, r2
    mov.w r2, @r11
    mov.w @r11, r3
    extu.w r3, r3
    cmp/ge r5, r3
    bf .L_0602837A
    mov.l .L_pool_0602839C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06028302
    mov #0x9, r1
    mov.b r1, @r14
.L_060282FE:
    bra .L_0602837A
    mov.l r13, @r12
.L_06028302:
    mov #0xA, r2
    mov.b r2, @r14
    bra .L_0602837A
    mov.l r10, @r12
.L_0602830A:
    mov.l .L_save_ghost_060283A0, r2
    jsr @r2
    nop
    mov #0xA, r3
    bra .L_0602837A
    mov.b r3, @r14
.L_06028316:
    mov.l .L_replay_chosen_060283A4, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_06028326
    mov #0xD, r1
    mov.b r1, @r14
    bra .L_0602837A
    mov.w r5, @r11
.L_06028326:
    mov.l .L_pool_060283A8, r1
    mov.l .L_pool_060283AC, r3
    mov.b r13, @r1
    mov.l r13, @r15
    jsr @r3
    nop
    bra .L_0602837A
    nop
.L_06028336:
    mov.w @r11, r3
    add #0x1, r3
    mov.w r3, @r11
    mov.w @r11, r2
    extu.w r2, r2
    cmp/gt r5, r2
    bf .L_0602837A
    mov.l .L_render_start_both_060283B0, r2
    jsr @r2
    nop
    mov.l .L_link_commands_call_060283B4, r3
    jsr @r3
    nop
    mov.l .L_show_course_picture_060283B8, r3
    mov #0x56, r2
    mov.w r2, @r11
    jsr @r3
    mov.l @r12, r4
    tst r0, r0
    bt .L_06028378
    mov.l .L_replay_chosen_060283A4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602836A
    bra .L_0602836C
    mov #0x2, r2
.L_0602836A:
    mov #0x3, r2
.L_0602836C:
    mov.l r2, @r15
    mov.l .L_pool_060283AC, r3
    jsr @r3
    nop
    bra .L_0602837A
    nop
.L_06028378:
    mov.l r10, @r12
.L_0602837A:
    mov.l .L_fade_step_060283BC, r2
    jsr @r2
    nop
    mov.l @r15, r0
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
    .2byte 0xFFFF
    .balign 4
.L_rank_last_race_06028398:
    .4byte rank_last_race
.L_pool_0602839C:
    .4byte SHARED_MODE
.L_save_ghost_060283A0:
    .4byte save_ghost
.L_replay_chosen_060283A4:
    .4byte replay_chosen
.L_pool_060283A8:
    .4byte SHARED_CAME_FROM
.L_pool_060283AC:
    .4byte main_clear_vblank_routines
.L_render_start_both_060283B0:
    .4byte render_start_both
.L_link_commands_call_060283B4:
    .4byte link_commands_call
.L_show_course_picture_060283B8:
    .4byte show_course_picture
.L_fade_step_060283BC:
    .4byte fade_step
