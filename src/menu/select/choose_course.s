/* choose_course: CCE's 0602E044-0602E657
 * The course select: up and down, confirm, back to the menu. Mirrored by a held combination at the
 * confirm (002FD728 = 1; the race reads it as VIEW_MIRRORED). In mode 4 the second pad moves a
 * cursor of its own. */
    .global choose_course
choose_course:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602E12C, r2
    add #-0xC, r15
    mov.l .L_pool_0602E134, r8
    mov r15, r4
    mov.l .L_rival_course_place_0602E138, r9
    add #0x8, r4
    mov.l .L_select_countdown_0602E13C, r10
    mov r4, r3
    mov.l .L_menu_ticks_0602E140, r11
    add #0x2, r4
    mov.l .L_course_cursor_0602E144, r12
    mov.l r3, @r15
    mov.w @(4, r2), r0
    mov.w r0, @r3
    mov.l r4, @(4, r15)
    mov.l .L_pool_0602E130, r3
    mov.l .L_course_page_ticks_0602E148, r13
    mov.w @(4, r3), r0
    mov.l .L_select_substep_0602E14C, r1
    mov.w r0, @r4
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602E0AA
    mov #0x0, r14
    cmp/eq #0x1, r0
    bf .L_0602E08E
    bra .L_0602E19C
    nop
.L_0602E08E:
    cmp/eq #0x2, r0
    bf .L_0602E096
    bra .L_0602E4BA
    nop
.L_0602E096:
    cmp/eq #0x3, r0
    bf .L_0602E09E
    bra .L_0602E602
    nop
.L_0602E09E:
    cmp/eq #0x4, r0
    bf .L_0602E0A6
    bra .L_0602E544
    nop
.L_0602E0A6:
    bra .L_0602E602
    nop
.L_0602E0AA:
    mov #0x3C, r7
    mov.l .L_pool_0602E150, r0
    mov #0x3F, r6
    mov.l .L_start_pressed_0602E160, r1
    mov #0x0, r5
    mov.b @r0, r2
    mov.l .L_course_places_0602E154, r0
    mov.b @(r0, r2), r3
    mov.b r3, @r12
    mov.b r14, @r9
    mov.l .L_rival_cursor_ticks_0602E158, r2
    mov.l .L_rival_cursor_on_0602E15C, r3
    mov.l r14, @r2
    mov.b r14, @r3
    mov #0x10, r3
    mov.b r14, @r1
    mov.l .L_pool_0602E164, r2
    mov.l .L_pool_0602E168, r1
    mov.w r14, @r2
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov.l .L_clear_box_0602E16C, r2
    jsr @r2
    mov #0x2E, r4
    add #0x8, r15
    mov.l .L_pool_0602E170, r4
    mov.l .L_fill_map_palette_0602E174, r3
    jsr @r3
    mov #0x10, r5
    mov.l .L_clear_nbg3_0602E178, r2
    jsr @r2
    nop
    mov.l .L_pool_0602E17C, r3
    mov.l .L_pool_0602E180, r5
    mov.l .L_pool_0602E184, r4
    mov.l .L_copy_bytes_0602E188, r2
    jsr @r2
    mov.l @r3, r6
    bsr draw_course_select
    mov.b @r12, r4
    mov #0x11, r2
    mov.l .L_select_ticks_unused_0602E18C, r3
    mov #0x3, r0
    mov.l .L_car_page_comes_back_0602E190, r1
    mov.b r2, @r13
    mov.w r14, @r3
    mov #0x1, r2
    mov.w .L_wpool_0602E128, r3
    mov.b r2, @r1
    mov.l .L_select_substep_0602E14C, r2
    mov.b r0, @r2
    mov.l r3, @r10
    /* == Ultimate: course_song == */
    mov.l .L_open_course_song, r3
    jsr @r3
    nop
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bt .L_0602E11C
    bra .L_0602E602
    nop
.L_0602E11C:
    mov.l .L_blink_rival_course_cursor_0602E194, r4
    mov.l .L_pool_0602E198, r3
    jsr @r3
    nop
    bra .L_0602E602
    nop
.L_wpool_0602E128:
    .2byte 0x0384
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E12C:
    .4byte main_pads
.L_pool_0602E130:
    .4byte main_pad_2
.L_pool_0602E134:
    .4byte SHARED_MODE
.L_rival_course_place_0602E138:
    .4byte rival_course_place
.L_select_countdown_0602E13C:
    .4byte select_countdown
.L_menu_ticks_0602E140:
    .4byte menu_ticks
.L_course_cursor_0602E144:
    .4byte course_cursor
.L_course_page_ticks_0602E148:
    .4byte course_page_ticks
.L_select_substep_0602E14C:
    .4byte select_substep
.L_pool_0602E150:
    .4byte SHARED_COURSE
.L_course_places_0602E154:
    .4byte course_places
.L_rival_cursor_ticks_0602E158:
    .4byte rival_cursor_ticks
.L_rival_cursor_on_0602E15C:
    .4byte rival_cursor_on
.L_start_pressed_0602E160:
    .4byte start_pressed
.L_pool_0602E164:
    .4byte VDP2_CCRNA
.L_pool_0602E168:
    .4byte MAP_NBG2
.L_clear_box_0602E16C:
    .4byte clear_box
.L_pool_0602E170:
    .4byte MAP_NBG2_RIGHT
.L_fill_map_palette_0602E174:
    .4byte fill_map_palette
.L_clear_nbg3_0602E178:
    .4byte clear_nbg3
.L_pool_0602E17C:
    .4byte SELECT_NAMES_SIZE
.L_pool_0602E180:
    .4byte CHARS_TEXT
.L_pool_0602E184:
    .4byte SELECT_NAMES_CHARS
.L_copy_bytes_0602E188:
    .4byte copy_bytes
.L_select_ticks_unused_0602E18C:
    .4byte select_ticks_unused
.L_car_page_comes_back_0602E190:
    .4byte car_page_comes_back
.L_blink_rival_course_cursor_0602E194:
    .4byte blink_rival_course_cursor
.L_pool_0602E198:
    .4byte main_add_vblank_routine
    /* == Ultimate: course_song == */
.L_open_course_song:
    .4byte open_course_song
.L_0602E19C:
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bf .L_0602E1C0
    mov.l @r10, r1
    mov.l .L_pool_0602E260, r2
    add #0x3B, r1
    jsr @r2
    mov #0x3C, r0
    mov.l .L_draw_countdown_0602E264, r1
    jsr @r1
    mov r0, r4
    mov.l @r10, r3
    add #-0x1, r3
    mov r3, r2
    mov.l r3, @r10
    cmp/pz r2
    bt .L_0602E1C0
    mov.l r14, @r10
.L_0602E1C0:
    mov.b @r13, r2
    add #0x1, r2
    mov.b r2, @r13
    mov.l .L_pool_0602E268, r10
    mov.l @r15, r3
    mov.w @r3, r2
    mov.w .L_wpool_0602E25C, r3
    extu.w r2, r2
    tst r3, r2
    bt .L_0602E20C
    mov #0x1, r6
    mov r6, r5
    jsr @r10
    mov #0x0, r4
    mov.b r14, @r13
    mov.b @r12, r3
    add #-0x1, r3
    mov.b r3, @r12
    mov.b @r12, r2
    cmp/pz r2
    bt .L_0602E1EE
    mov #0x4, r2
    mov.b r2, @r12
.L_0602E1EE:
    mov.b @r12, r3
    mov.l .L_course_order_0602E26C, r0
    mov.b @(r0, r3), r2
    mov.l .L_pool_0602E270, r1
    mov.b r2, @r1
    bsr draw_course_names
    mov.b @r12, r4
    mov.l .L_menu_state_0602E274, r3
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf .L_0602E208
    bsr draw_course_times
    nop
.L_0602E208:
    bra .L_0602E24C
    nop
.L_0602E20C:
    mov.l @r15, r0
    mov.w @r0, r2
    mov.w .L_wpool_0602E25E, r1
    extu.w r2, r2
    tst r1, r2
    bt .L_0602E280
    mov #0x1, r6
    mov r6, r5
    jsr @r10
    mov #0x0, r4
    mov.b r14, @r13
    mov.b @r12, r3
    add #0x1, r3
    mov.b r3, @r12
    mov.b @r12, r2
    mov #0x4, r3
    cmp/gt r3, r2
    bf .L_0602E232
    mov.b r14, @r12
.L_0602E232:
    mov.b @r12, r3
    mov.l .L_course_order_0602E26C, r0
    mov.b @(r0, r3), r2
    mov.l .L_pool_0602E270, r1
    mov.b r2, @r1
    bsr draw_course_names
    mov.b @r12, r4
    mov.l .L_menu_state_0602E274, r3
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf .L_0602E24C
    bsr draw_course_times
    nop
.L_0602E24C:
    mov.l .L_start_course_picture_out_0602E278, r3
    jsr @r3
    nop
    mov #0x1F, r2
    mov.l .L_rival_cursor_end_0602E27C, r3
    mov.w r14, @r11
    bra .L_0602E3CC
    mov.b r2, @r3
.L_wpool_0602E25C:
    .2byte 0x1000
.L_wpool_0602E25E:
    .2byte 0x2000
    .balign 4
.L_pool_0602E260:
    .4byte main_divide_long
.L_draw_countdown_0602E264:
    .4byte draw_countdown
.L_pool_0602E268:
    .4byte main_play_sound
.L_course_order_0602E26C:
    .4byte course_order
.L_pool_0602E270:
    .4byte SHARED_COURSE
.L_menu_state_0602E274:
    .4byte menu_state
.L_start_course_picture_out_0602E278:
    .4byte start_course_picture_out
.L_rival_cursor_end_0602E27C:
    .4byte rival_cursor_end
.L_0602E280:
    /* == Ultimate: course_song == */
    mov.l .L_course_song_step_2, r3
    jsr @r3
    nop
    mov.l .L_pool_0602E354, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602E34E, r2
    extu.w r0, r4
    tst r4, r2
    bf .L_0602E2A2
    mov.w .L_wpool_0602E350, r3
    tst r4, r3
    bf .L_0602E2A2
    mov.l .L_start_pressed_0602E358, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bt .L_0602E2A2
    mov.l .L_select_countdown_0602E35C, r3
    mov.l @r3, r0
    tst r0, r0
    bf .L_0602E38C
.L_0602E2A2:
    mov #0x1, r2
    mov.l .L_pool_0602E360, r6
    mov #0x40, r5
    mov.l .L_pool_0602E364, r7
    mov.b r14, @r6
    mov.b r2, @r7
    mov.l @r15, r3
    mov.l .L_pool_0602E354, r2
    mov.w @r2, r1
    mov.w r1, @r3
    mov.l @r15, r4
    mov.w @r4, r4
    extu.w r4, r4
    mov r4, r3
    tst r5, r3
    bt .L_0602E2E6
    mov #0x20, r1
    tst r4, r1
    bt .L_0602E2E6
    mov #0x10, r3
    tst r4, r3
    bt .L_0602E2E6
    mov #0x8, r1
    tst r4, r1
    bf .L_0602E2E6
    mov.w .L_wpool_0602E352, r3
    tst r4, r3
    bf .L_0602E2E6
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bt .L_0602E312
    mov #0x1, r2
    bra .L_0602E312
    mov.b r2, @r6
.L_0602E2E6:
    mov.l @r15, r4
    mov.w @r4, r4
    extu.w r4, r4
    tst r4, r5
    bt .L_0602E312
    mov #0x20, r3
    tst r4, r3
    bf .L_0602E312
    mov #0x10, r2
    tst r4, r2
    bf .L_0602E312
    mov #0x8, r3
    tst r4, r3
    bt .L_0602E312
    mov.w .L_wpool_0602E352, r2
    tst r4, r2
    bf .L_0602E312
    mov.l .L_pool_0602E368, r3
    mov.b @r3, r0
    cmp/eq #0x3, r0
    bf .L_0602E312
    mov.b r14, @r7
.L_0602E312:
    /* == Ultimate: course_song == */
    mov.l .L_close_course_song, r3
    jsr @r3
    nop
    mov #0x3, r6
    mov #0x1, r5
    jsr @r10
    mov #0x0, r4
    mov #0x4, r3
    mov.l .L_select_substep_0602E36C, r2
    mov #0x3, r1
    mov.l .L_rival_cycle_speed_0602E370, r0
    mov.b r3, @r2
    mov.l r1, @r0
    mov.l .L_lit_cycle_speed_0602E374, r3
    mov.l .L_select_ticks_unused_0602E378, r2
    mov.l r1, @r3
    mov.w r14, @r2
    mov.l .L_car_page_comes_back_0602E37C, r3
    mov.l .L_flash_count_0602E380, r1
    mov.b r14, @r3
    mov.b r14, @r1
    mov.w r14, @r11
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bf .L_0602E3CC
    mov.l .L_blink_rival_course_cursor_0602E384, r4
    mov.l .L_pool_0602E388, r2
    jsr @r2
    nop
    bsr clear_rival_course_cursor
    nop
    bra .L_0602E3CC
    nop
.L_wpool_0602E34E:
    .2byte 0x0400
.L_wpool_0602E350:
    .2byte 0x0200
.L_wpool_0602E352:
    .2byte 0x0080
    .balign 4
.L_pool_0602E354:
    .4byte main_pads
.L_start_pressed_0602E358:
    .4byte start_pressed
.L_select_countdown_0602E35C:
    .4byte select_countdown
.L_pool_0602E360:
    .4byte SHARED_MIRRORED
.L_pool_0602E364:
    .4byte SHARED_LINK_NO_RIVALS
.L_pool_0602E368:
    .4byte SHARED_MODE
.L_select_substep_0602E36C:
    .4byte select_substep
.L_rival_cycle_speed_0602E370:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602E374:
    .4byte lit_cycle_speed
.L_select_ticks_unused_0602E378:
    .4byte select_ticks_unused
.L_car_page_comes_back_0602E37C:
    .4byte car_page_comes_back
.L_flash_count_0602E380:
    .4byte flash_count
.L_blink_rival_course_cursor_0602E384:
    .4byte blink_rival_course_cursor
.L_pool_0602E388:
    .4byte main_remove_vblank_routine
    /* == Ultimate: course_song == */
.L_course_song_step_2:
    .4byte course_song_step
.L_close_course_song:
    .4byte close_course_song
.L_0602E38C:
    mov.l .L_pool_0602E43C, r3
    mov.w @(2, r3), r0
    mov.w .L_wpool_0602E434, r2
    extu.w r0, r0
    tst r2, r0
    bt .L_0602E3CC
    mov.l .L_pool_0602E440, r1
    mov.b @r1, r0
    cmp/eq #0x4, r0
    bt .L_0602E3CC
    mov #0x0, r6
    mov #0x1, r5
    jsr @r10
    mov r6, r4
    mov.b @r8, r0
    cmp/eq #0x3, r0
    bf .L_0602E3B4
    mov.l .L_link_close_0602E444, r2
    jsr @r2
    nop
.L_0602E3B4:
    /* == Ultimate: course_song == */
    mov.l .L_close_course_song_2, r3
    jsr @r3
    nop
    mov.l .L_start_fade_out_0602E448, r3
    jsr @r3
    nop
    mov.l .L_pool_0602E44C, r5
    mov.l .L_titled_bin_name_11F0_0602E450, r4
    mov.l .L_pool_0602E454, r2
    jsr @r2
    nop
    mov.l .L_select_substep_0602E458, r2
    mov #0x2, r3
    mov.b r3, @r2
    mov.w r14, @r11
.L_0602E3CC:
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bf .L_0602E480
    mov.l .L_pool_0602E45C, r4
    mov.w .L_wpool_0602E436, r3
    mov.w @r4, r4
    extu.w r4, r4
    tst r4, r3
    bf .L_0602E3E4
    mov.w .L_wpool_0602E438, r2
    tst r4, r2
    bt .L_0602E3E8
.L_0602E3E4:
    mov.l .L_rival_cursor_ticks_0602E460, r3
    mov.l r14, @r3
.L_0602E3E8:
    mov.l @(4, r15), r2
    mov.w @r2, r3
    mov.w .L_wpool_0602E436, r2
    extu.w r3, r3
    tst r2, r3
    bt .L_0602E40E
    mov #0x1, r6
    mov r6, r5
    jsr @r10
    mov #0x0, r4
    mov.b @r9, r3
    add #-0x1, r3
    mov.b r3, @r9
    mov.b @r9, r2
    cmp/pz r2
    bt .L_0602E480
    mov #0x4, r2
    bra .L_0602E480
    mov.b r2, @r9
.L_0602E40E:
    mov.l @(4, r15), r1
    mov.w @r1, r3
    extu.w r3, r3
    mov.w .L_wpool_0602E438, r1
    tst r1, r3
    bt .L_0602E464
    mov #0x1, r6
    mov r6, r5
    jsr @r10
    mov #0x0, r4
    mov.b @r9, r3
    add #0x1, r3
    mov.b r3, @r9
    mov.b @r9, r2
    mov #0x4, r3
    cmp/gt r3, r2
    bf .L_0602E480
    bra .L_0602E480
    mov.b r14, @r9
.L_wpool_0602E434:
    .2byte 0x0100
.L_wpool_0602E436:
    .2byte 0x1000
.L_wpool_0602E438:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E43C:
    .4byte main_pads
.L_pool_0602E440:
    .4byte SHARED_MODE
.L_link_close_0602E444:
    .4byte link_close
.L_start_fade_out_0602E448:
    .4byte start_fade_out
.L_pool_0602E44C:
    .4byte LOAD_PLACE
.L_titled_bin_name_11F0_0602E450:
    .4byte titled_bin_name_11F0
.L_pool_0602E454:
    .4byte main_queue_file
.L_select_substep_0602E458:
    .4byte select_substep
.L_pool_0602E45C:
    .4byte main_pad_2
.L_rival_cursor_ticks_0602E460:
    .4byte rival_cursor_ticks
    /* == Ultimate: course_song == */
.L_close_course_song_2:
    .4byte close_course_song
.L_0602E464:
    mov.l @(4, r15), r4
    mov.w @r4, r4
    mov.w .L_wpool_0602E506, r3
    extu.w r4, r4
    tst r4, r3
    bf .L_0602E476
    mov.w .L_wpool_0602E508, r2
    tst r4, r2
    bt .L_0602E480
.L_0602E476:
    mov #0x1, r2
    mov.l .L_rival_cursor_on_0602E510, r1
    mov.l .L_rival_cursor_ticks_0602E50C, r3
    mov.l r14, @r3
    mov.b r2, @r1
.L_0602E480:
    mov.b @r13, r0
    cmp/eq #0x10, r0
    bf .L_0602E4A8
    mov.w .L_wpool_0602E50A, r2
    mov.l .L_pool_0602E514, r3
    mov.w r2, @r3
    mov.w .L_wpool_0602E508, r6
    mov.l .L_pool_0602E518, r5
    mov.l .L_pool_0602E51C, r4
    mov.l .L_fill_map_char_0602E520, r2
    jsr @r2
    nop
    mov.l .L_pool_0602E524, r3
    bsr load_course_picture
    mov.b @r3, r4
    mov.l .L_start_course_picture_in_0602E528, r1
    jsr @r1
    nop
    bra .L_0602E602
    nop
.L_0602E4A8:
    mov.b @r13, r1
    mov #0x10, r3
    cmp/gt r3, r1
    bt .L_0602E4B4
    bra .L_0602E602
    nop
.L_0602E4B4:
    mov #0x11, r1
    bra .L_0602E602
    mov.b r1, @r13
.L_0602E4BA:
    mov.w @r11, r2
    add #0x1, r2
    mov.w r2, @r11
    mov.w @r11, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602E4D2
    mov.l .L_pool_0602E52C, r2
    jsr @r2
    nop
    bra .L_0602E602
    nop
.L_0602E4D2:
    mov #0x55, r0
    mov.w @r11, r2
    extu.w r2, r2
    cmp/gt r0, r2
    bt .L_0602E4E0
    bra .L_0602E602
    nop
.L_0602E4E0:
    mov.l .L_pool_0602E530, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_0602E4EE
    bra .L_0602E602
    nop
.L_0602E4EE:
    mov #0x56, r3
    mov.l .L_menu_state_0602E534, r1
    mov #0x3, r2
    mov.l .L_select_colours_0602E53C, r4
    mov.w r3, @r11
    mov.b r2, @r1
    mov.l .L_pool_0602E538, r3
    mov.l .L_pool_0602E540, r2
    jsr @r2
    mov.w r14, @r3
    bra .L_0602E602
    nop
.L_wpool_0602E506:
    .2byte 0x0400
.L_wpool_0602E508:
    .2byte 0x0200
.L_wpool_0602E50A:
    .2byte 0x1F00
    .balign 4
.L_rival_cursor_ticks_0602E50C:
    .4byte rival_cursor_ticks
.L_rival_cursor_on_0602E510:
    .4byte rival_cursor_on
.L_pool_0602E514:
    .4byte VDP2_CCRNA
.L_pool_0602E518:
    .4byte CHARS_PICTURE
.L_pool_0602E51C:
    .4byte MAP_NBG1
.L_fill_map_char_0602E520:
    .4byte fill_map_char
.L_pool_0602E524:
    .4byte SHARED_COURSE
.L_start_course_picture_in_0602E528:
    .4byte start_course_picture_in
.L_pool_0602E52C:
    .4byte main_load_queued_files
.L_pool_0602E530:
    .4byte main_files_loading
.L_menu_state_0602E534:
    .4byte menu_state
.L_pool_0602E538:
    .4byte VDP2_CHCTLB
.L_select_colours_0602E53C:
    .4byte select_colours
.L_pool_0602E540:
    .4byte main_remove_vblank_routine
.L_0602E544:
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bf .L_0602E568
    mov.l @r10, r1
    mov.l .L_pool_0602E618, r3
    add #0x3B, r1
    jsr @r3
    mov #0x3C, r0
    mov.l .L_draw_countdown_0602E61C, r2
    jsr @r2
    mov r0, r4
    mov.l @r10, r3
    add #-0x1, r3
    mov r3, r2
    mov.l r3, @r10
    cmp/pz r2
    bt .L_0602E568
    mov.l r14, @r10
.L_0602E568:
    mov.b @r8, r0
    cmp/eq #0x4, r0
    bf .L_0602E572
    bsr clear_rival_course_cursor
    nop
.L_0602E572:
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
    mov.b @r13, r0
    cmp/eq #0x10, r0
    bf .L_0602E59A
    mov.w .L_wpool_0602E616, r6
    mov.l .L_pool_0602E620, r5
    mov.l .L_pool_0602E624, r4
    mov.l .L_fill_map_char_0602E628, r2
    jsr @r2
    nop
    mov.l .L_pool_0602E62C, r3
    bsr load_course_picture
    mov.b @r3, r4
    mov.l .L_start_course_picture_in_0602E630, r1
    jsr @r1
    nop
    bra .L_0602E5CE
    nop
.L_0602E59A:
    mov #0x1B, r3
    mov.b @r13, r1
    cmp/ge r3, r1
    bf .L_0602E5CE
    mov.b @r13, r0
    cmp/eq #0x1B, r0
    bf .L_0602E5B0
    mov.l .L_write_course_picture_fade_0602E634, r4
    mov.l .L_pool_0602E638, r1
    jsr @r1
    nop
.L_0602E5B0:
    mov.l .L_course_picture_blend_0602E63C, r4
    mov.w @r4, r3
    add #0x3, r3
    mov.w r3, @r4
    mov.b @r13, r0
    cmp/eq #0x20, r0
    bf .L_0602E5CE
    mov #0xF, r2
    mov.l .L_pool_0602E640, r3
    mov.w r2, @r4
    mov.l .L_write_course_picture_fade_0602E634, r4
    jsr @r3
    nop
    mov #0x20, r2
    mov.b r2, @r13
.L_0602E5CE:
    mov.w @r11, r3
    add #0x1, r3
    mov.w r3, @r11
    mov.w @r11, r2
    mov #0xA, r3
    extu.w r2, r2
    cmp/gt r3, r2
    bf .L_0602E602
    mov.w r14, @r11
    mov.l .L_flash_count_0602E644, r1
    mov.b @r1, r2
    add #0x1, r2
    exts.b r2, r0
    mov.b r2, @r1
    cmp/eq #0x3, r0
    bf .L_0602E602
    mov #0x1, r0
    mov.l .L_rival_cycle_speed_0602E648, r1
    mov #0x12, r2
    mov.l .L_lit_cycle_speed_0602E64C, r3
    mov.l r0, @r1
    mov.l r0, @r3
    mov.l .L_select_state_0602E650, r3
    mov.l .L_course_picture_fade_0602E654, r1
    mov.b r2, @r3
    mov.b r14, @r1
.L_0602E602:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602E616:
    .2byte 0x0200
    .balign 4
.L_pool_0602E618:
    .4byte main_divide_long
.L_draw_countdown_0602E61C:
    .4byte draw_countdown
.L_pool_0602E620:
    .4byte CHARS_PICTURE
.L_pool_0602E624:
    .4byte MAP_NBG1
.L_fill_map_char_0602E628:
    .4byte fill_map_char
.L_pool_0602E62C:
    .4byte SHARED_COURSE
.L_start_course_picture_in_0602E630:
    .4byte start_course_picture_in
.L_write_course_picture_fade_0602E634:
    .4byte write_course_picture_fade
.L_pool_0602E638:
    .4byte main_add_vblank_routine
.L_course_picture_blend_0602E63C:
    .4byte course_picture_blend
.L_pool_0602E640:
    .4byte main_remove_vblank_routine
.L_flash_count_0602E644:
    .4byte flash_count
.L_rival_cycle_speed_0602E648:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602E64C:
    .4byte lit_cycle_speed
.L_select_state_0602E650:
    .4byte select_state
.L_course_picture_fade_0602E654:
    .4byte course_picture_fade
