/* records_step: CCE's 0603304E-0603372D
 * The records screen by select_state: left and right pick mode, course or race type, up and down
 * change it, then the list, or a stored lap's replay. */
    .global records_step
records_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l .L_pool_060330B8, r5
    mov.w @(4, r5), r0
    mov.l .L_course_order_060330BC, r11
    extu.w r0, r4
    mov.l .L_pool_060330C0, r12
    mov.l .L_records_ticks_060330C4, r9
    mov.l .L_records_page_060330A0, r10
    mov.l .L_records_value_060330C8, r13
    mov.l .L_records_cursor_060330CC, r14
    mov.l .L_select_state_060330D0, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_060330D4
    cmp/eq #0x3, r0
    bf .L_06033082
    bra .L_060333F2
    nop
.L_06033082:
    cmp/eq #0x6, r0
    bf .L_0603308A
    bra .L_060336E0
    nop
.L_0603308A:
    cmp/eq #0xD, r0
    bf .L_06033092
    bra .L_06033644
    nop
.L_06033092:
    cmp/eq #0x21, r0
    bf .L_0603309A
    bra .L_06033418
    nop
.L_0603309A:
    bra .L_0603371A
    nop
    .2byte 0xFFFF
    .balign 4
.L_records_page_060330A0:
    .4byte records_page
.L_pool_060330A4:
    .4byte SHARED_CHOSEN
.L_records_page_first_060330A8:
    .4byte records_page_first
.L_pool_060330AC:
    .4byte SHARED_MODE
.L_pool_060330B0:
    .4byte SHARED_COURSE
.L_pool_060330B4:
    .4byte SHARED_ARCADE_TYPE
.L_pool_060330B8:
    .4byte main_pads
.L_course_order_060330BC:
    .4byte course_order
.L_pool_060330C0:
    .4byte main_play_sound
.L_records_ticks_060330C4:
    .4byte records_ticks
.L_records_value_060330C8:
    .4byte records_value
.L_records_cursor_060330CC:
    .4byte records_cursor
.L_select_state_060330D0:
    .4byte select_state
.L_060330D4:
    mov.l .L_pool_06033234, r2
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov #0x1, r6
    mov #0x0, r5
    jsr @r12
    mov r5, r4
    mov #0xF, r12
    mov.l .L_pool_06033238, r3
    mov #0x0, r0
    mov.l .L_pool_06033248, r5
    mov.w r12, @r3
    mov.l .L_pool_0603323C, r2
    mov.l .L_pool_06033240, r1
    mov.l .L_pool_0603324C, r4
    mov.w r2, @r1
    mov.l .L_pool_06033244, r2
    mov.l .L_set_nbg1_maps_06033250, r3
    jsr @r3
    mov.w r0, @r2
    mov.l .L_pool_06033254, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x13, r0
    bf .L_06033110
    mov.l .L_pool_06033258, r2
    jsr @r2
    mov #0x19, r4
.L_06033110:
    mov.l .L_records_cycles_0603325C, r4
    mov #0x10, r3
    mov.l r3, @r15
    mov r4, r11
    mov.w .L_wpool_0603322E, r3
    add r3, r4
    mov.l r4, @(16, r15)
    mov r4, r2
    cmp/hs r2, r11
    bt/s .L_06033208
    mov #0x0, r8
.L_06033126:
    mov.l r8, @(8, r15)
    mov.l .L_pool_06033260, r0
    mov.w @(r0, r8), r7
    extu.w r7, r7
    mov.l r7, @(4, r15)
    mov.l @(4, r15), r3
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    and r12, r7
    shll8 r7
    shll2 r7
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    and r12, r3
    shll2 r3
    shll2 r3
    shll r3
    or r3, r7
    mov.l @(4, r15), r0
    mov r11, r5
    mov.l .L_make_gradient_06033268, r2
    shar r0
    mov.l .L_pool_06033264, r3
    and #0xF, r0
    mov.l @(8, r15), r6
    or r0, r7
    add r3, r6
    mov.w @r6, r6
    mov.l r11, @(12, r15)
    jsr @r2
    mov #0xA, r4
    mov #0xA, r7
    mov.l @(12, r15), r6
    mov.l @r15, r4
    mov.l .L_set_cycled_colour_0603326C, r3
    jsr @r3
    mov #0x14, r5
    add #0x28, r11
    mov.l .L_pool_06033260, r0
    add #0x2, r8
    mov.l @r15, r2
    add #0x1, r2
    mov.l r2, @r15
    mov.l r8, @(8, r15)
    mov.w @(r0, r8), r7
    extu.w r7, r7
    mov.l r7, @(4, r15)
    shar r7
    mov.l @(4, r15), r3
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    and r12, r7
    shll8 r7
    shll2 r7
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    and r12, r3
    shll2 r3
    mov.l @(4, r15), r0
    mov r11, r5
    mov.l .L_make_gradient_06033268, r2
    shll2 r3
    mov.l @(8, r15), r6
    shll r3
    or r3, r7
    shar r0
    mov.l .L_pool_06033264, r3
    and #0xF, r0
    or r0, r7
    add r3, r6
    mov.w @r6, r6
    mov.l r11, @(12, r15)
    jsr @r2
    mov #0xA, r4
    mov.l @(12, r15), r6
    mov #0xA, r7
    mov.l @r15, r4
    mov.l .L_set_cycled_colour_0603326C, r3
    jsr @r3
    mov #0x14, r5
    mov.l @r15, r2
    add #0x28, r11
    add #0x1, r2
    mov.l r2, @r15
    mov.l @(16, r15), r3
    cmp/hs r3, r11
    bf/s .L_06033126
    add #0x2, r8
.L_06033208:
    mov.l .L_load_records_colours_06033270, r2
    jsr @r2
    nop
    mov #0x10, r6
    mov.l .L_pool_06033278, r4
    mov.l .L_load_colours_06033274, r12
    jsr @r12
    mov #0x30, r5
    mov.l .L_pool_0603327C, r4
    mov #0x10, r6
    jsr @r12
    mov #0x40, r5
    mov.w .L_wpool_06033230, r5
    mov.l .L_pool_06033280, r4
    jsr @r12
    mov #0x10, r6
    mov.w .L_wpool_06033232, r5
    bra .L_06033284
    mov #0x10, r6
.L_wpool_0603322E:
    .2byte 0x0280
.L_wpool_06033230:
    .2byte 0x00A0
.L_wpool_06033232:
    .2byte 0x00B0
    .balign 4
.L_pool_06033234:
    .4byte main_stop_sound
.L_pool_06033238:
    .4byte VDP2_BGON
.L_pool_0603323C:
    .4byte 0x0000C008
.L_pool_06033240:
    .4byte VDP2_PNCN1
.L_pool_06033244:
    .4byte VDP2_CCRNA
.L_pool_06033248:
    .4byte MAP_NBG1_RIGHT
.L_pool_0603324C:
    .4byte MAP_NBG1
.L_set_nbg1_maps_06033250:
    .4byte set_nbg1_maps
.L_pool_06033254:
    .4byte main_pad_types
.L_pool_06033258:
    .4byte main_set_pad_repeat
.L_records_cycles_0603325C:
    .4byte records_cycles
.L_pool_06033260:
    .4byte REC_COLOURS_4
.L_pool_06033264:
    .4byte REC_COLOURS_5
.L_make_gradient_06033268:
    .4byte make_gradient
.L_set_cycled_colour_0603326C:
    .4byte set_cycled_colour
.L_load_records_colours_06033270:
    .4byte load_records_colours
.L_load_colours_06033274:
    .4byte load_colours
.L_pool_06033278:
    .4byte REC_COLOURS_8
.L_pool_0603327C:
    .4byte REC_COLOURS_9
.L_pool_06033280:
    .4byte REC_COLOURS_10
.L_06033284:
    mov.l .L_pool_06033334, r4
    jsr @r12
    nop
    mov.w .L_wpool_0603332C, r5
    mov.l .L_pool_06033338, r4
    jsr @r12
    mov #0x10, r6
    mov.w .L_wpool_0603332E, r5
    mov.l .L_pool_0603333C, r4
    jsr @r12
    mov #0x10, r6
    mov.l .L_pool_06033340, r3
    mov.l .L_pool_06033344, r5
    mov.l .L_pool_06033348, r4
    mov.l .L_copy_bytes_0603334C, r2
    jsr @r2
    mov.l @r3, r6
    mov.w .L_wpool_06033330, r3
    mov.l .L_pool_06033344, r7
    mov.l .L_pool_06033350, r6
    mov.l .L_pool_06033354, r5
    mov.l .L_pool_06033358, r4
    mov.l .L_put_full_map_0603335C, r2
    jsr @r2
    mov.l r3, @-r15
    add #0x4, r15
    mov.w .L_wpool_06033330, r6
    mov.l .L_pool_06033360, r4
    jsr @r12
    mov r6, r5
    mov.l .L_pool_06033364, r3
    mov.l .L_pool_06033368, r5
    mov.l .L_pool_0603336C, r4
    mov.l .L_copy_bytes_0603334C, r2
    jsr @r2
    mov.l @r3, r6
    mov.w .L_wpool_06033332, r11
    mov.w .L_wpool_06033330, r6
    mov.l .L_pool_06033370, r4
    jsr @r12
    mov r11, r5
    mov #0x0, r3
    mov.l .L_pool_06033374, r2
    mov.l .L_start_fade_in_06033378, r1
    jsr @r1
    mov.w r3, @r2
    mov.l .L_menu_ticks_0603337C, r1
    mov #0x0, r0
    mov.l .L_course_places_06033380, r2
    mov r0, r3
    mov.w r0, @r1
    mov #0xA, r1
    mov.l r0, @r9
    mov.b @(1, r10), r0
    extu.b r0, r0
    mov.b @(r0, r2), r3
    mov.l .L_course_cursor_06033384, r0
    mov.b r3, @r0
    mov.b r1, @r14
    mov r10, r3
    mov.l .L_select_state_06033388, r0
    mov.l r3, @r15
    mov.b @r3, r1
    mov #0x3, r3
    mov.b r1, @r13
    mov.l .L_clear_layers_0603338C, r1
    jsr @r1
    mov.b r3, @r0
    mov.l @r15, r4
    bsr draw_records_modes
    mov.b @r4, r4
    mov.l .L_course_cursor_06033384, r2
    bsr draw_records_courses
    mov.b @r2, r4
    mov.l @r15, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06033394
    mov.l .L_clear_records_race_types_06033390, r2
    jsr @r2
    nop
    bra .L_0603339A
    nop
.L_wpool_0603332C:
    .2byte 0x00C0
.L_wpool_0603332E:
    .2byte 0x00D0
.L_wpool_06033330:
    .2byte 0x0100
.L_wpool_06033332:
    .2byte 0x0200
    .balign 4
.L_pool_06033334:
    .4byte REC_COLOURS_11
.L_pool_06033338:
    .4byte REC_COLOURS_12
.L_pool_0603333C:
    .4byte REC_COLOURS_13
.L_pool_06033340:
    .4byte REC_BACK_SIZE
.L_pool_06033344:
    .4byte CHARS_BACK
.L_pool_06033348:
    .4byte REC
.L_copy_bytes_0603334C:
    .4byte copy_bytes
.L_pool_06033350:
    .4byte MAP_NBG0_RIGHT
.L_pool_06033354:
    .4byte MAP_NBG0
.L_pool_06033358:
    .4byte REC_BACK_MAP
.L_put_full_map_0603335C:
    .4byte put_full_map
.L_pool_06033360:
    .4byte REC_BACK_COLOURS
.L_pool_06033364:
    .4byte REC_SEA_SIDE_PICTURE_SIZE
.L_pool_06033368:
    .4byte MAP_NBG1
.L_pool_0603336C:
    .4byte REC_SEA_SIDE_PICTURE_CHARS
.L_pool_06033370:
    .4byte REC_COURSES_COLOURS
.L_pool_06033374:
    .4byte VDP2_CCRNB
.L_start_fade_in_06033378:
    .4byte start_fade_in
.L_menu_ticks_0603337C:
    .4byte menu_ticks
.L_course_places_06033380:
    .4byte course_places
.L_course_cursor_06033384:
    .4byte course_cursor
.L_select_state_06033388:
    .4byte select_state
.L_clear_layers_0603338C:
    .4byte clear_layers
.L_clear_records_race_types_06033390:
    .4byte clear_records_race_types
.L_06033394:
    mov.b @(2, r10), r0
    bsr draw_records_race_types
    mov r0, r4
.L_0603339A:
    mov #0x0, r2
    mov.l .L_pool_06033494, r3
    mov #0x0, r5
    mov.w .L_wpool_06033488, r1
    mov.w r2, @r3
    mov.l .L_pool_06033498, r0
    mov.w r1, @r0
    mov.w .L_wpool_0603348A, r2
    mov.l .L_pool_0603349C, r1
    mov.l .L_set_nbg0_scroll_060334A0, r3
    mov.w r2, @r1
    jsr @r3
    mov r5, r4
    mov.l .L_set_nbg3_scroll_060334A4, r2
    mov #0x0, r5
    jsr @r2
    mov r5, r4
    mov.w .L_wpool_0603348C, r3
    mov.l .L_pool_060334A8, r2
    mov.w .L_wpool_0603348E, r1
    mov.w r3, @r2
    mov.l .L_pool_060334AC, r0
    mov.w r1, @r0
    mov.l .L_pool_060334B0, r5
    mov.l .L_pool_060334B4, r4
    mov.l .L_fill_map_char_060334B8, r3
    jsr @r3
    mov r11, r6
    mov.l .L_pool_060334B0, r5
    mov.l .L_pool_060334BC, r4
    mov.l .L_fill_map_char_060334B8, r2
    jsr @r2
    mov r11, r6
    mov.l .L_records_colours_060334C0, r4
    mov.l .L_pool_060334C4, r3
    jsr @r3
    nop
    mov.l .L_records_table_step_now_060334C8, r3
    mov #0x1F, r1
    mov.l .L_records_still_ticks_060334CC, r0
    mov #0x1, r2
    mov.b r2, @r3
    bra .L_0603371A
    mov.l r1, @r0
.L_060333F2:
    mov.l @r9, r2
    add #0x1, r2
    mov r2, r0
    cmp/eq #0x55, r0
    bf/s .L_06033404
    mov.l r2, @r9
    mov #0x21, r2
    mov.l .L_select_state_060334D0, r1
    mov.b r2, @r1
.L_06033404:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra records_table_step
    mov.l @r15+, r14
.L_06033418:
    mov.w .L_wpool_06033490, r2
    tst r4, r2
    bt .L_0603345E
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov.b @r14, r3
    add #-0x1, r3
    mov.b r3, @r14
    mov.b @r10, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06033442
    mov.b @r14, r2
    mov #0xA, r3
    cmp/ge r3, r2
    bt .L_0603344E
    mov #0xB, r1
    bra .L_0603344E
    mov.b r1, @r14
.L_06033442:
    mov #0xA, r3
    mov.b @r14, r2
    cmp/ge r3, r2
    bt .L_0603344E
    mov #0xC, r1
    mov.b r1, @r14
.L_0603344E:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bt .L_060334EA
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r10), r3
    bra .L_060335D6
    mov.b r3, @r13
.L_0603345E:
    mov.l .L_pool_060334D4, r1
    tst r4, r1
    bt .L_060334FC
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov.b @r14, r3
    add #0x1, r3
    mov.b r3, @r14
    mov.b @r10, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060334D8
    mov #0xB, r3
    mov.b @r14, r2
    cmp/gt r3, r2
    bf .L_060334E4
    mov #0xA, r1
    bra .L_060334E4
    mov.b r1, @r14
.L_wpool_06033488:
    .2byte 0x00B8
.L_wpool_0603348A:
    .2byte 0x02C0
.L_wpool_0603348C:
    .2byte 0x0300
.L_wpool_0603348E:
    .2byte 0x0F03
.L_wpool_06033490:
    .2byte 0x4000
    .2byte 0xFFFF
    .balign 4
.L_pool_06033494:
    .4byte VDP2_WPSX1
.L_pool_06033498:
    .4byte VDP2_WPSY1
.L_pool_0603349C:
    .4byte VDP2_WPEX1
.L_set_nbg0_scroll_060334A0:
    .4byte set_nbg0_scroll
.L_set_nbg3_scroll_060334A4:
    .4byte set_nbg3_scroll
.L_pool_060334A8:
    .4byte VDP2_WCTLA
.L_pool_060334AC:
    .4byte VDP2_WCTLB
.L_pool_060334B0:
    .4byte CHARS_PICTURE
.L_pool_060334B4:
    .4byte MAP_NBG1
.L_fill_map_char_060334B8:
    .4byte fill_map_char
.L_pool_060334BC:
    .4byte MAP_NBG1_RIGHT
.L_records_colours_060334C0:
    .4byte records_colours
.L_pool_060334C4:
    .4byte main_add_vblank_routine
.L_records_table_step_now_060334C8:
    .4byte records_table_step_now
.L_records_still_ticks_060334CC:
    .4byte records_still_ticks
.L_select_state_060334D0:
    .4byte select_state
.L_pool_060334D4:
    .4byte 0x00008000
.L_060334D8:
    mov.b @r14, r2
    mov #0xC, r3
    cmp/gt r3, r2
    bf .L_060334E4
    mov #0xA, r1
    mov.b r1, @r14
.L_060334E4:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_060334F2
.L_060334EA:
    mov.l .L_course_cursor_060335A4, r3
    mov.b @r3, r2
    bra .L_060335D6
    mov.b r2, @r13
.L_060334F2:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r10), r3
    bra .L_060335D6
    mov.b r3, @r13
.L_060334FC:
    mov.w .L_wpool_060335A0, r1
    tst r4, r1
    bt .L_0603354C
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov #0x0, r3
    mov.l .L_records_still_ticks_060335A8, r2
    mov.l r3, @r2
    mov.b @r13, r1
    add #-0x1, r1
    mov.b r1, @r13
    mov.b @r13, r3
    cmp/pz r3
    bt .L_06033526
    mov.b @r14, r3
    add #-0xA, r3
    mov.l .L_records_page_ends_060335AC, r0
    mov.b @(r0, r3), r1
    mov.b r1, @r13
.L_06033526:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_06033542
    mov.b @r13, r2
    mov.l .L_course_cursor_060335A4, r3
    mov.b r2, @r3
    mov.b @r14, r1
    mov.b @r13, r0
    add #-0xA, r1
    mov.b @(r0, r11), r2
    add r10, r1
    mov.b r2, @r1
    bra .L_060335D6
    nop
.L_06033542:
    mov.b @r14, r0
    mov.b @r13, r3
    add #-0xA, r0
    bra .L_060335D6
    mov.b r3, @(r0, r10)
.L_0603354C:
    mov.w .L_wpool_060335A2, r1
    tst r1, r4
    bt .L_060335B0
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov #0x0, r3
    mov.l .L_records_still_ticks_060335A8, r2
    mov.l r3, @r2
    mov.b @r13, r1
    add #0x1, r1
    mov.b r1, @r13
    mov.b @r13, r3
    mov.b @r14, r1
    add #-0xA, r1
    mov.l .L_records_page_ends_060335AC, r0
    mov.b @(r0, r1), r1
    extu.b r1, r1
    cmp/gt r1, r3
    bf .L_0603357A
    mov #0x0, r1
    mov.b r1, @r13
.L_0603357A:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_06033596
    mov.b @r13, r2
    mov.l .L_course_cursor_060335A4, r3
    mov.b r2, @r3
    mov.b @r14, r1
    mov.b @r13, r0
    add #-0xA, r1
    mov.b @(r0, r11), r2
    add r10, r1
    mov.b r2, @r1
    bra .L_060335D6
    nop
.L_06033596:
    mov.b @r14, r0
    mov.b @r13, r3
    add #-0xA, r0
    bra .L_060335D6
    mov.b r3, @(r0, r10)
.L_wpool_060335A0:
    .2byte 0x1000
.L_wpool_060335A2:
    .2byte 0x2000
    .balign 4
.L_course_cursor_060335A4:
    .4byte course_cursor
.L_records_still_ticks_060335A8:
    .4byte records_still_ticks
.L_records_page_ends_060335AC:
    .4byte records_page_ends
.L_060335B0:
    mov.w @(2, r5), r0
    extu.w r0, r0
    mov.w .L_wpool_060336A0, r2
    tst r2, r0
    bt .L_060335D6
    mov #0x3, r3
    mov.l .L_pool_060336A4, r0
    mov #0x0, r6
    mov.b r3, @r0
    mov #0x1, r5
    jsr @r12
    mov r6, r4
    mov.l .L_select_state_060336A8, r1
    mov #0x0, r3
    mov.l r3, @r9
    mov #0x6, r2
    mov.l .L_start_fade_out_060336AC, r3
    jsr @r3
    mov.b r2, @r1
.L_060335D6:
    mov.l .L_records_still_ticks_060336B0, r0
    mov.l @r0, r3
    add #0x1, r3
    mov.l r3, @r0
    mov r3, r0
    cmp/eq #0x14, r0
    bf/s .L_060335EE
    mov r3, r4
    mov #0x1, r1
    mov.l .L_records_table_step_now_060336B4, r2
    bra .L_060335FA
    mov.b r1, @r2
.L_060335EE:
    mov #0x14, r2
    cmp/gt r2, r4
    bf .L_060335FA
    mov.l .L_records_still_ticks_060336B0, r1
    mov #0x15, r0
    mov.l r0, @r1
.L_060335FA:
    bsr records_table_step
    nop
    mov r10, r4
    mov.l r4, @r15
    bsr draw_records_modes
    mov.b @r4, r4
    mov.l .L_course_cursor_060336B8, r2
    bsr draw_records_courses
    mov.b @r2, r4
    mov.l @r15, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0603362C
    add #0x14, r15
    mov.l .L_clear_records_race_types_060336BC, r2
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0603362C:
    mov.b @(2, r10), r0
    add #0x14, r15
    lds.l @r15+, pr
    mov r0, r4
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_records_race_types
    mov.l @r15+, r14
.L_06033644:
    mov.l @r9, r1
    mov #0x55, r2
    add #0x1, r1
    mov r1, r0
    mov.l r1, @r9
    cmp/gt r2, r0
    bf .L_0603371A
    mov #0x56, r1
    mov.l .L_records_picture_kind_060336C4, r2
    mov.l r1, @r9
    mov.l .L_course_cursor_060336B8, r1
    mov.b @r1, r0
    mov.b @(r0, r11), r3
    mov.l .L_pool_060336C0, r0
    mov.b r3, @r0
    mov.l .L_show_course_picture_060336C8, r3
    jsr @r3
    mov.b @r2, r4
    tst r0, r0
    bt .L_06033698
    mov.l .L_pool_060336CC, r3
    jsr @r3
    nop
    mov #0x1, r1
    mov.l .L_pool_060336D0, r3
    mov.b r1, @r3
    mov.l .L_menu_result_060336D4, r4
    mov.l .L_replay_disc_ghost_060336D8, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_06033686
    bra .L_06033688
    mov #0x4, r1
.L_06033686:
    mov #0x3, r1
.L_06033688:
    mov.l r1, @r4
    mov #0x1, r3
    mov.l .L_pool_060336DC, r2
    mov #0x2, r1
    mov.l .L_pool_060336A4, r0
    mov.b r3, @r2
    bra .L_0603371A
    mov.b r1, @r0
.L_06033698:
    mov.l .L_records_picture_kind_060336C4, r3
    mov #0x0, r2
    bra .L_0603371A
    mov.b r2, @r3
.L_wpool_060336A0:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_060336A4:
    .4byte SHARED_CAME_FROM
.L_select_state_060336A8:
    .4byte select_state
.L_start_fade_out_060336AC:
    .4byte start_fade_out
.L_records_still_ticks_060336B0:
    .4byte records_still_ticks
.L_records_table_step_now_060336B4:
    .4byte records_table_step_now
.L_course_cursor_060336B8:
    .4byte course_cursor
.L_clear_records_race_types_060336BC:
    .4byte clear_records_race_types
.L_pool_060336C0:
    .4byte SHARED_COURSE
.L_records_picture_kind_060336C4:
    .4byte records_picture_kind
.L_show_course_picture_060336C8:
    .4byte show_course_picture
.L_pool_060336CC:
    .4byte main_clear_vblank_routines
.L_pool_060336D0:
    .4byte SHARED_MODE
.L_menu_result_060336D4:
    .4byte menu_result
.L_replay_disc_ghost_060336D8:
    .4byte replay_disc_ghost
.L_pool_060336DC:
    .4byte SHARED_CHOSEN
.L_060336E0:
    mov.l @r9, r0
    add #0x1, r0
    cmp/eq #0x55, r0
    bf/s .L_0603371A
    mov.l r0, @r9
    mov #0x3, r1
    mov.l .L_menu_state_060337D0, r2
    mov.b r1, @r2
    mov.l .L_records_scroll_060337D4, r4
    mov.l .L_pool_060337D8, r1
    jsr @r1
    nop
    mov.l .L_records_colours_060337DC, r4
    mov.l .L_pool_060337D8, r3
    jsr @r3
    nop
    mov.l .L_set_nbg3_scroll_060337E0, r2
    mov #0x0, r5
    jsr @r2
    mov r5, r4
    mov.l .L_pool_060337E4, r3
    mov #0x1, r6
    mov #0x0, r5
    jsr @r3
    mov r5, r4
    mov #0x0, r6
    mov r6, r5
    jsr @r12
    mov r6, r4
.L_0603371A:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
