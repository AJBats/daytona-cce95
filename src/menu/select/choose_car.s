/* choose_car: CCE's 0602ED00-0602F53B
 * The car select for one or two players: car_step per player: car (0), gearbox (1), then the chosen
 * car flashes. The other player's side answers to the second pad. */
    .global choose_car
choose_car:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_0602EDD8, r1
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602EDB8, r2
    add #-0xC, r15
    mov.l .L_select_countdown_0602EDC0, r13
    mov r15, r4
    mov.l .L_secret_cars_open_0602EDC4, r8
    add #0x8, r4
    mov.l .L_menu_ticks_0602EDC8, r9
    mov r4, r3
    mov.l .L_pool_0602EDCC, r10
    add #0x2, r4
    mov.l .L_pool_0602EDD0, r11
    mov.l r3, @(4, r15)
    mov.w @(4, r2), r0
    mov.w r0, @r3
    mov.l r4, @r15
    mov.l .L_pool_0602EDBC, r3
    mov.l .L_car_step_0602EDD4, r12
    mov.w @(4, r3), r0
    mov.l .L_select_substep_0602EDDC, r2
    mov.w r0, @r4
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602ED6E
    mov.b @r1, r4
    cmp/eq #0x1, r0
    bt .L_0602EDE4
    cmp/eq #0x2, r0
    bf .L_0602ED52
    bra .L_0602F404
    nop
.L_0602ED52:
    cmp/eq #0x3, r0
    bf .L_0602ED5A
    bra .L_0602F464
    nop
.L_0602ED5A:
    cmp/eq #0x4, r0
    bf .L_0602ED62
    bra .L_0602F4F4
    nop
.L_0602ED62:
    cmp/eq #0x6, r0
    bf .L_0602ED6A
    bra car_list_2p_done
    nop
.L_0602ED6A:
    bra car_list_2p_done
    nop
.L_0602ED6E:
    mov r4, r0
    cmp/eq #0x3, r0
    bf .L_0602ED7A
    mov.l .L_pool_0602EDE0, r3
    mov.b @r3, r0
    mov.b r0, @r8
.L_0602ED7A:
    mov r14, r0
    mov.b r0, @(1, r12)
    mov.b r0, @r12
    mov.b @r11, r3
    mov.b @r8, r2
    extu.b r2, r2
    add #0x7, r2
    cmp/gt r2, r3
    bf .L_0602ED92
    mov.b @r8, r2
    add #0x7, r2
    mov.b r2, @r11
.L_0602ED92:
    mov.b @(1, r11), r0
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r0
    bf .L_0602EDA4
    mov.b @r8, r0
    add #0x7, r0
    mov.b r0, @(1, r11)
.L_0602EDA4:
    bsr draw_car_select
    mov.b @r11, r4
    mov.l .L_select_substep_0602EDDC, r3
    mov #0x1, r2
    mov.w .L_wpool_0602EDB4, r1
    mov.b r2, @r3
    bra car_list_2p_done
    mov.l r1, @r13
.L_wpool_0602EDB4:
    .2byte 0x0384
    .2byte 0xFFFF
    .balign 4
.L_pool_0602EDB8:
    .4byte main_pads
.L_pool_0602EDBC:
    .4byte main_pad_2
.L_select_countdown_0602EDC0:
    .4byte select_countdown
.L_secret_cars_open_0602EDC4:
    .4byte secret_cars_open
.L_menu_ticks_0602EDC8:
    .4byte menu_ticks
.L_pool_0602EDCC:
    .4byte main_remove_vblank_routine
.L_pool_0602EDD0:
    .4byte SHARED_CAR_1
.L_car_step_0602EDD4:
    .4byte car_step
.L_pool_0602EDD8:
    .4byte SHARED_MODE
.L_select_substep_0602EDDC:
    .4byte select_substep
.L_pool_0602EDE0:
    .4byte SHARED_LINK_CARS_OPEN
.L_0602EDE4:
    mov r4, r0
    cmp/eq #0x4, r0
    bf .L_0602EE08
    mov.l @r13, r1
    mov.l .L_pool_0602EE98, r3
    add #0x3B, r1
    jsr @r3
    mov #0x3C, r0
    mov.l .L_draw_countdown_0602EE9C, r1
    jsr @r1
    mov r0, r4
    mov.l @r13, r3
    add #-0x1, r3
    mov r3, r2
    mov.l r3, @r13
    cmp/pz r2
    bt .L_0602EE08
    mov.l r14, @r13
.L_0602EE08:
    mov.l .L_pool_0602EEA0, r13
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt .L_0602EE2C
    cmp/eq #0x1, r0
    bf .L_0602EE18
    bra .L_0602EFE8
    nop
.L_0602EE18:
    cmp/eq #0x2, r0
    bf .L_0602EE20
    bra .L_0602F178
    nop
.L_0602EE20:
    cmp/eq #0x3, r0
    bf .L_0602EE28
    bra .L_0602F0F2
    nop
.L_0602EE28:
    bra car_list_1p_done
    nop
    /* == Ultimate: car_pictures == */
.L_0602EE2C:
    mov.l .L_pool_0602EE34, r0  /* was the up test, done there */
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_pool_0602EE34:
    .4byte SELECT_OUR_CODE_3
    /* Player 1's car list after up is pressed. tools/car_pictures.py's code comes back here, and at
     * the next names that say so. */
    .global car_list_1p_up
car_list_1p_up:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    mov.b @r4, r3
    add #-0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    cmp/pz r2
    bt .L_0602EE54
    mov.b @r8, r2
    add #0x7, r2
    mov.b r2, @r11
.L_0602EE54:
    bsr draw_car_names
    nop
    mov.l .L_pool_0602EEA4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602EE66
    mov.l .L_draw_mirror_mark_0602EEA8, r1
    jsr @r1
    nop
.L_0602EE66:
    mov.l .L_draw_car_details_0602EEAC, r3
    jsr @r3
    nop
    mov.l .L_menu_state_0602EEB0, r2
    mov.b @r2, r0
    cmp/eq #0xC, r0
    bt/s .L_0602EE7C
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602EE88
.L_0602EE7C:
    mov.l .L_draw_car_cursor_0602EEB4, r3
    jsr @r3
    mov #0x0, r4
    mov #0x1B, r6
    bra .L_0602EE8C
    mov #0x2B, r5
.L_0602EE88:
    mov #0x1B, r6
    mov #0x2E, r5
.L_0602EE8C:
    bsr draw_car_picture
    mov #0x0, r4
    bra car_list_1p_done
    nop
    .byte 0x10, 0x00, 0xFF, 0xFF
    .balign 4
.L_pool_0602EE98:
    .4byte main_divide_long
.L_draw_countdown_0602EE9C:
    .4byte draw_countdown
.L_pool_0602EEA0:
    .4byte main_play_sound
.L_pool_0602EEA4:
    .4byte SHARED_MIRRORED
.L_draw_mirror_mark_0602EEA8:
    .4byte draw_mirror_mark
.L_draw_car_details_0602EEAC:
    .4byte draw_car_details
.L_menu_state_0602EEB0:
    .4byte menu_state
.L_draw_car_cursor_0602EEB4:
    .4byte draw_car_cursor
    /* Player 1's car list when up isn't pressed. tools/car_pictures.py's code comes back here. */
    .global car_list_1p_not_up
car_list_1p_not_up:
    mov.l @(4, r15), r1
    mov.w @r1, r3
    mov.w .L_wpool_0602EF9E, r1
    extu.w r3, r3
    tst r1, r3
    bt .L_0602EF14
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r2
    bf .L_0602EEE2
    mov.b r14, @r11
.L_0602EEE2:
    bsr draw_car_names
    nop
    mov.l .L_draw_car_details_0602EFA8, r2
    jsr @r2
    nop
    mov.l .L_menu_state_0602EFAC, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_0602EEFC
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602EF08
.L_0602EEFC:
    mov.l .L_draw_car_cursor_0602EFB0, r3
    jsr @r3
    mov #0x0, r4
    mov #0x1B, r6
    bra .L_0602EF0C
    mov #0x2B, r5
.L_0602EF08:
    mov #0x1B, r6
    mov #0x2E, r5
.L_0602EF0C:
    bsr draw_car_picture
    mov #0x0, r4
    bra car_list_1p_done
    nop
.L_0602EF14:
    mov.l .L_pool_0602EFB4, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602EFA0, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_0602EF36
    mov.w .L_wpool_0602EFA2, r2
    tst r4, r2
    bf .L_0602EF36
    mov.l .L_start_pressed_0602EFB8, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bt .L_0602EF36
    mov.l .L_select_countdown_0602EFBC, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602EF60
.L_0602EF36:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov #0x1, r3
    mov.b r3, @r12
    bsr draw_gearboxes
    mov #0x0, r4
    mov.l .L_car_1_colours_0602EFC0, r4
    mov.l .L_pool_0602EFC4, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_car_1_flashes_0602EFC8, r3
    mov.l r2, @r3
    mov.l .L_car_1_cycle_place_0602EFCC, r1
    mov #0x1, r3
    mov.l .L_car_1_cycle_speed_0602EFD0, r0
    mov.l r2, @r1
    bra car_list_1p_done
    mov.l r3, @r0
.L_0602EF60:
    mov.l .L_pool_0602EFB4, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_0602EFA4, r3
    extu.w r0, r0
    tst r3, r0
    bf .L_0602EF70
    bra car_list_1p_done
    nop
.L_0602EF70:
    mov.l .L_pool_0602EFD4, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bf .L_0602EF7C
    bra car_list_1p_done
    nop
.L_0602EF7C:
    mov.l .L_car_2_colours_0602EFD8, r4
    jsr @r10
    nop
    mov.l .L_clear_car_details_0602EFDC, r2
    jsr @r2
    nop
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.l .L_course_picture_blend_0602EFE0, r2
    mov #0x2, r1
    mov.l .L_select_substep_0602EFE4, r0
    mov #0xF, r3
    mov.w r3, @r2
    bra car_list_1p_done
    mov.b r1, @r0
.L_wpool_0602EF9E:
    .2byte 0x2000
.L_wpool_0602EFA0:
    .2byte 0x0400
.L_wpool_0602EFA2:
    .2byte 0x0200
.L_wpool_0602EFA4:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_draw_car_details_0602EFA8:
    .4byte draw_car_details
.L_menu_state_0602EFAC:
    .4byte menu_state
.L_draw_car_cursor_0602EFB0:
    .4byte draw_car_cursor
.L_pool_0602EFB4:
    .4byte main_pads
.L_start_pressed_0602EFB8:
    .4byte start_pressed
.L_select_countdown_0602EFBC:
    .4byte select_countdown
.L_car_1_colours_0602EFC0:
    .4byte car_1_colours
.L_pool_0602EFC4:
    .4byte main_add_vblank_routine
.L_car_1_flashes_0602EFC8:
    .4byte car_1_flashes
.L_car_1_cycle_place_0602EFCC:
    .4byte car_1_cycle_place
.L_car_1_cycle_speed_0602EFD0:
    .4byte car_1_cycle_speed
.L_pool_0602EFD4:
    .4byte SHARED_MODE
.L_car_2_colours_0602EFD8:
    .4byte car_2_colours
.L_clear_car_details_0602EFDC:
    .4byte clear_car_details
.L_course_picture_blend_0602EFE0:
    .4byte course_picture_blend
.L_select_substep_0602EFE4:
    .4byte select_substep
.L_0602EFE8:
    mov.l .L_pool_0602F0A8, r9
    mov.l @(4, r15), r2
    mov.w @r2, r3
    extu.w r3, r3
    mov.w .L_wpool_0602F0A0, r2
    tst r2, r3
    bt .L_0602F018
    mov.b @r9, r1
    add #-0x1, r1
    mov.b r1, @r9
    mov.b @r9, r3
    cmp/pz r3
    bt .L_0602F008
    mov.l .L_pool_0602F0A8, r3
    bra .L_0602F010
    mov.b r14, @r3
.L_0602F008:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
.L_0602F010:
    bsr draw_gearboxes
    mov #0x0, r4
    bra car_list_1p_done
    nop
.L_0602F018:
    mov.l @(4, r15), r3
    mov.w @r3, r1
    mov.w .L_wpool_0602F0A2, r3
    extu.w r1, r1
    tst r3, r1
    bt .L_0602F048
    mov.b @r9, r1
    add #0x1, r1
    mov.b r1, @r9
    mov #0x1, r1
    mov.b @r9, r0
    cmp/gt r1, r0
    bf .L_0602F038
    mov.l .L_pool_0602F0A8, r0
    bra .L_0602F040
    mov.b r1, @r0
.L_0602F038:
    mov r1, r6
    mov r1, r5
    jsr @r13
    mov #0x0, r4
.L_0602F040:
    bsr draw_gearboxes
    mov #0x0, r4
    bra car_list_1p_done
    nop
.L_0602F048:
    mov.l .L_pool_0602F0AC, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602F0A4, r1
    extu.w r0, r4
    tst r4, r1
    bf .L_0602F06A
    mov.w .L_wpool_0602F0A6, r2
    tst r4, r2
    bf .L_0602F06A
    mov.l .L_start_pressed_0602F0B0, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F06A
    mov.l .L_select_countdown_0602F0B4, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602F0C8
.L_0602F06A:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov.l .L_menu_state_0602F0B8, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F082
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602F088
.L_0602F082:
    mov #0x2, r3
    bra .L_0602F08C
    mov.b r3, @r12
.L_0602F088:
    mov #0x3, r1
    mov.b r1, @r12
.L_0602F08C:
    bsr draw_chosen_gearbox
    mov #0x0, r4
    mov.l .L_car_1_cycle_speed_0602F0BC, r3
    mov #0x3, r2
    mov.l .L_car_1_flashes_0602F0C0, r1
    mov.l r2, @r3
    mov.l r14, @r1
    mov.l .L_car_1_cycle_place_0602F0C4, r2
    bra car_list_1p_done
    mov.l r14, @r2
.L_wpool_0602F0A0:
    .2byte 0x1000
.L_wpool_0602F0A2:
    .2byte 0x2000
.L_wpool_0602F0A4:
    .2byte 0x0400
.L_wpool_0602F0A6:
    .2byte 0x0200
    .balign 4
.L_pool_0602F0A8:
    .4byte SHARED_GEARBOX_1
.L_pool_0602F0AC:
    .4byte main_pads
.L_start_pressed_0602F0B0:
    .4byte start_pressed
.L_select_countdown_0602F0B4:
    .4byte select_countdown
.L_menu_state_0602F0B8:
    .4byte menu_state
.L_car_1_cycle_speed_0602F0BC:
    .4byte car_1_cycle_speed
.L_car_1_flashes_0602F0C0:
    .4byte car_1_flashes
.L_car_1_cycle_place_0602F0C4:
    .4byte car_1_cycle_place
.L_0602F0C8:
    mov.l .L_pool_0602F158, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_0602F154, r3
    extu.w r0, r0
    tst r3, r0
    bt car_list_1p_done
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.l .L_course_picture_blend_0602F15C, r2
    mov #0xF, r3
    mov.w r3, @r2
    mov.b r14, @r12
    bsr clear_gearboxes
    mov r14, r4
    mov.l .L_car_1_colours_0602F160, r4
    jsr @r10
    nop
    bra car_list_1p_done
    nop
.L_0602F0F2:
    mov.l .L_pool_0602F158, r3
    mov.w .L_wpool_0602F154, r2
    mov.w @(2, r3), r0
    extu.w r0, r0
    tst r2, r0
    bt .L_0602F116
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.b r14, @r12
    bsr clear_gearboxes
    mov r14, r4
    mov.l .L_car_1_colours_0602F160, r4
    jsr @r10
    nop
    bra car_list_1p_done
    nop
.L_0602F116:
    mov.l .L_car_page_comes_back_0602F164, r4
    mov.l .L_menu_state_0602F168, r1
    mov.b @r1, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F128
    mov r0, r5
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_0602F13E
.L_0602F128:
    mov.b @(1, r12), r0
    cmp/eq #0x3, r0
    bf car_list_1p_done
    mov #0x3, r2
    mov.l .L_select_substep_0602F16C, r3
    mov.b r14, @r4
    mov.b r2, @r3
    mov.w r14, @r9
    mov.l .L_car_page_ticks_0602F170, r2
    bra car_list_1p_done
    mov.b r14, @r2
.L_0602F13E:
    mov #0x3, r2
    mov.l .L_select_substep_0602F16C, r3
    mov #0x3, r1
    mov.l .L_lit_cycle_speed_0602F174, r0
    mov.b r14, @r4
    mov.b r2, @r3
    mov.w r14, @r9
    mov.l .L_car_page_ticks_0602F170, r2
    mov.b r14, @r2
    bra car_list_1p_done
    mov.l r1, @r0
.L_wpool_0602F154:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_0602F158:
    .4byte main_pads
.L_course_picture_blend_0602F15C:
    .4byte course_picture_blend
.L_car_1_colours_0602F160:
    .4byte car_1_colours
.L_car_page_comes_back_0602F164:
    .4byte car_page_comes_back
.L_menu_state_0602F168:
    .4byte menu_state
.L_select_substep_0602F16C:
    .4byte select_substep
.L_car_page_ticks_0602F170:
    .4byte car_page_ticks
.L_lit_cycle_speed_0602F174:
    .4byte lit_cycle_speed
.L_0602F178:
    mov.l .L_car_1_cycle_place_0602F260, r3
    mov.l @r3, r2
    tst r2, r2
    bf car_list_1p_done
    mov.l .L_car_1_flashes_0602F264, r2
    mov.l @r2, r1
    add #0x1, r1
    mov r1, r0
    mov.l r1, @r2
    cmp/eq #0x3, r0
    bf car_list_1p_done
    mov.l .L_car_1_colours_0602F268, r4
    jsr @r10
    nop
    mov #0x3, r3
    mov.b r3, @r12
    /* After player 1's car list. tools/car_pictures.py's code comes back here. */
    .global car_list_1p_done
car_list_1p_done:
    mov.l .L_menu_state_0602F26C, r1
    mov.b @r1, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F1AC
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bt .L_0602F1AC
    bra car_list_2p_done
    nop
.L_0602F1AC:
    mov.l .L_car_2_flashes_0602F270, r9
    mov.l .L_pool_0602F274, r4
    mov.b @(1, r12), r0
    cmp/eq #0x0, r0
    bt .L_0602F1D2
    cmp/eq #0x1, r0
    bf .L_0602F1BE
    bra .L_0602F2C8
    nop
.L_0602F1BE:
    cmp/eq #0x2, r0
    bf .L_0602F1C6
    bra .L_0602F3DC
    nop
.L_0602F1C6:
    cmp/eq #0x3, r0
    bf .L_0602F1CE
    bra .L_0602F3B4
    nop
.L_0602F1CE:
    bra car_list_2p_done
    nop
    /* == Ultimate: car_pictures == */
.L_0602F1D2:
    mov.l .L_pool_0602F1D8, r0  /* was the up test, done there */
    jmp @r0
    nop
    .balign 4
.L_pool_0602F1D8:
    .4byte SELECT_OUR_CODE_4
    /* Player 2's car list after up is pressed. tools/car_pictures.py's code comes back here. */
    .global car_list_2p_up
car_list_2p_up:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    add #0x1, r4
    mov.b @r4, r3
    add #-0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    cmp/pz r2
    bt/s .L_0602F1FE
    mov #0x1, r4
    mov.b @r8, r0
    add #0x7, r0
    mov.b r0, @(1, r11)
.L_0602F1FE:
    bsr draw_car_cursor
    nop
    bsr draw_car_names
    nop
    mov.l .L_draw_car_details_0602F278, r3
    jsr @r3
    nop
    bra .L_0602F24E
    nop
    /* Player 2's car list when up isn't pressed. tools/car_pictures.py's code comes back here. */
    .global car_list_2p_not_up
car_list_2p_not_up:
    mov.l @r15, r2
    mov.w @r2, r1
    mov.w .L_wpool_0602F25C, r2
    extu.w r1, r1
    tst r2, r1
    bt .L_0602F27C
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    add #0x1, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r2
    bf/s .L_0602F240
    mov #0x1, r4
    mov r14, r0
    mov.b r0, @(1, r11)
.L_0602F240:
    bsr draw_car_cursor
    nop
    bsr draw_car_names
    nop
    mov.l .L_draw_car_details_0602F278, r3
    jsr @r3
    nop
.L_0602F24E:
    mov #0x1B, r6
    mov #0x49, r5
    bsr draw_car_picture
    mov #0x1, r4
    bra car_list_2p_done
    nop
    .2byte 0x1000
.L_wpool_0602F25C:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_car_1_cycle_place_0602F260:
    .4byte car_1_cycle_place
.L_car_1_flashes_0602F264:
    .4byte car_1_flashes
.L_car_1_colours_0602F268:
    .4byte car_1_colours
.L_menu_state_0602F26C:
    .4byte menu_state
.L_car_2_flashes_0602F270:
    .4byte car_2_flashes
.L_pool_0602F274:
    .4byte main_pad_2
.L_draw_car_details_0602F278:
    .4byte draw_car_details
.L_0602F27C:
    mov.w @(2, r4), r0
    extu.w r0, r5
    mov.w .L_wpool_0602F328, r1
    tst r5, r1
    bf .L_0602F2A0
    mov.w .L_wpool_0602F32A, r3
    tst r5, r3
    bf .L_0602F2A0
    mov.l .L_start_pressed_0602F330, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F2A0
    mov.l .L_select_countdown_0602F334, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0602F2A0
    bra car_list_2p_done
    nop
.L_0602F2A0:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov #0x1, r0
    mov.b r0, @(1, r12)
    bsr draw_gearboxes
    mov r0, r4
    mov.l .L_car_2_colours_0602F338, r4
    mov.l .L_pool_0602F33C, r2
    jsr @r2
    nop
    mov.l .L_car_2_cycle_place_0602F340, r2
    mov #0x1, r1
    mov.l .L_car_2_cycle_speed_0602F344, r0
    mov #0x0, r3
    mov.l r3, @r9
    mov.l r3, @r2
    bra car_list_2p_done
    mov.l r1, @r0
.L_0602F2C8:
    mov.l .L_pool_0602F348, r11
    mov.l @r15, r2
    mov.w @r2, r3
    extu.w r3, r3
    mov.w .L_wpool_0602F32C, r2
    tst r2, r3
    bt .L_0602F2F8
    mov.b @r11, r1
    add #-0x1, r1
    mov.b r1, @r11
    mov.b @r11, r3
    cmp/pz r3
    bt .L_0602F2E8
    mov.l .L_pool_0602F348, r3
    bra .L_0602F2F0
    mov.b r14, @r3
.L_0602F2E8:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
.L_0602F2F0:
    bsr draw_gearboxes
    mov #0x1, r4
    bra car_list_2p_done
    nop
.L_0602F2F8:
    mov.l @r15, r3
    mov.w @r3, r1
    mov.w .L_wpool_0602F32E, r3
    extu.w r1, r1
    tst r3, r1
    bt .L_0602F34C
    mov.b @r11, r1
    add #0x1, r1
    mov.b r1, @r11
    mov #0x1, r1
    mov.b @r11, r0
    cmp/gt r1, r0
    bf .L_0602F318
    mov.l .L_pool_0602F348, r0
    bra .L_0602F320
    mov.b r1, @r0
.L_0602F318:
    mov r1, r6
    mov r1, r5
    jsr @r13
    mov #0x0, r4
.L_0602F320:
    bsr draw_gearboxes
    mov #0x1, r4
    bra car_list_2p_done
    nop
.L_wpool_0602F328:
    .2byte 0x0400
.L_wpool_0602F32A:
    .2byte 0x0200
.L_wpool_0602F32C:
    .2byte 0x1000
.L_wpool_0602F32E:
    .2byte 0x2000
    .balign 4
.L_start_pressed_0602F330:
    .4byte start_pressed
.L_select_countdown_0602F334:
    .4byte select_countdown
.L_car_2_colours_0602F338:
    .4byte car_2_colours
.L_pool_0602F33C:
    .4byte main_add_vblank_routine
.L_car_2_cycle_place_0602F340:
    .4byte car_2_cycle_place
.L_car_2_cycle_speed_0602F344:
    .4byte car_2_cycle_speed
.L_pool_0602F348:
    .4byte SHARED_GEARBOX_2
.L_0602F34C:
    mov.w @(2, r4), r0
    extu.w r0, r5
    mov.w .L_wpool_0602F438, r1
    tst r5, r1
    bf .L_0602F36C
    mov.w .L_wpool_0602F43A, r2
    tst r5, r2
    bf .L_0602F36C
    mov.l .L_start_pressed_0602F440, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F36C
    mov.l .L_select_countdown_0602F444, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602F38C
.L_0602F36C:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    bsr draw_chosen_gearbox
    mov #0x1, r4
    mov.l .L_car_2_cycle_speed_0602F448, r3
    mov #0x0, r1
    mov #0x3, r2
    mov #0x2, r0
    mov.l r2, @r3
    mov.l r1, @r9
    mov.l .L_car_2_cycle_place_0602F44C, r2
    mov.l r1, @r2
    bra car_list_2p_done
    mov.b r0, @(1, r12)
.L_0602F38C:
    mov.w @(2, r4), r0
    extu.w r0, r0
    mov.w .L_wpool_0602F43C, r3
    tst r3, r0
    bf .L_0602F39A
    bra car_list_2p_done
    nop
.L_0602F39A:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov r14, r0
    mov.b r0, @(1, r12)
    bsr clear_gearboxes
    mov #0x1, r4
    mov.l .L_car_2_colours_0602F450, r4
    jsr @r10
    nop
    bra car_list_2p_done
    nop
.L_0602F3B4:
    mov.w @(2, r4), r0
    extu.w r0, r0
    mov.w .L_wpool_0602F43C, r3
    tst r3, r0
    bf .L_0602F3C2
    bra car_list_2p_done
    nop
.L_0602F3C2:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov r14, r0
    mov.b r0, @(1, r12)
    bsr clear_gearboxes
    mov #0x1, r4
    mov.l .L_car_2_colours_0602F450, r4
    jsr @r10
    nop
    bra car_list_2p_done
    nop
.L_0602F3DC:
    mov.l .L_car_2_cycle_place_0602F44C, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0602F3E8
    bra car_list_2p_done
    nop
.L_0602F3E8:
    mov.l @r9, r2
    add #0x1, r2
    mov r2, r0
    cmp/eq #0x3, r0
    bt/s .L_0602F3F8
    mov.l r2, @r9
    bra car_list_2p_done
    nop
.L_0602F3F8:
    mov.l .L_car_2_colours_0602F450, r4
    jsr @r10
    nop
    mov #0x3, r0
    bra car_list_2p_done
    mov.b r0, @(1, r12)
.L_0602F404:
    mov.l .L_course_picture_blend_0602F454, r3
    mov.w @r3, r0
    cmp/eq #0xF, r0
    bf/s .L_0602F41A
    mov r0, r4
    mov.l .L_write_course_picture_fade_0602F458, r4
    mov.l .L_pool_0602F45C, r2
    jsr @r2
    nop
    bra .L_0602F42E
    nop
.L_0602F41A:
    cmp/pl r4
    bt .L_0602F42E
    mov.l .L_course_picture_blend_0602F454, r0
    mov.l .L_write_course_picture_fade_0602F458, r4
    jsr @r10
    mov.w r14, @r0
    mov #0x10, r3
    mov.l .L_select_state_0602F460, r2
    bra car_list_2p_done
    mov.b r3, @r2
.L_0602F42E:
    mov.l .L_course_picture_blend_0602F454, r0
    mov.w @r0, r1
    add #-0x3, r1
    bra car_list_2p_done
    mov.w r1, @r0
.L_wpool_0602F438:
    .2byte 0x0400
.L_wpool_0602F43A:
    .2byte 0x0200
.L_wpool_0602F43C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_start_pressed_0602F440:
    .4byte start_pressed
.L_select_countdown_0602F444:
    .4byte select_countdown
.L_car_2_cycle_speed_0602F448:
    .4byte car_2_cycle_speed
.L_car_2_cycle_place_0602F44C:
    .4byte car_2_cycle_place
.L_car_2_colours_0602F450:
    .4byte car_2_colours
.L_course_picture_blend_0602F454:
    .4byte course_picture_blend
.L_write_course_picture_fade_0602F458:
    .4byte write_course_picture_fade
.L_pool_0602F45C:
    .4byte main_add_vblank_routine
.L_select_state_0602F460:
    .4byte select_state
.L_0602F464:
    mov.l .L_menu_state_0602F51C, r0
    mov.b @r0, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F474
    mov r0, r5
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_0602F49C
.L_0602F474:
    mov r4, r0
    cmp/eq #0x4, r0
    bf .L_0602F482
    mov #0x18, r2
    mov.l .L_select_state_0602F520, r3
    bra .L_0602F488
    mov.b r2, @r3
.L_0602F482:
    mov #0x14, r0
    mov.l .L_select_state_0602F520, r1
    mov.b r0, @r1
.L_0602F488:
    bsr clear_car_details
    nop
    mov.l .L_car_1_colours_0602F524, r4
    jsr @r10
    nop
    mov.l .L_car_2_colours_0602F528, r4
    jsr @r10
    nop
    bra car_list_2p_done
    nop
.L_0602F49C:
    mov.w @r9, r3
    add #0x1, r3
    mov.w r3, @r9
    mov #0xA, r3
    mov.w @r9, r2
    extu.w r2, r2
    cmp/gt r3, r2
    bf car_list_2p_done
    mov.w r14, @r9
    mov.l .L_car_page_ticks_0602F52C, r1
    mov.b @r1, r2
    add #0x1, r2
    mov.b r2, @r1
    exts.b r2, r0
    cmp/eq #0x3, r0
    bf car_list_2p_done
    mov.l .L_car_1_colours_0602F524, r4
    jsr @r10
    nop
    mov #0x1, r3
    mov.l .L_lit_cycle_speed_0602F530, r2
    mov.l r3, @r2
    mov.l .L_menu_state_0602F51C, r1
    mov.b @r1, r0
    cmp/eq #0xA, r0
    bt .L_0602F4D8
    cmp/eq #0xB, r0
    bt .L_0602F4E8
    bra car_list_2p_done
    nop
.L_0602F4D8:
    mov.l .L_select_substep_0602F534, r0
    mov #0x4, r3
    mov.b r3, @r0
    mov.l .L_start_fade_out_0602F538, r3
    jsr @r3
    mov.w r14, @r9
    bra car_list_2p_done
    nop
.L_0602F4E8:
    mov.l .L_select_state_0602F520, r0
    mov #0x14, r3
    bsr clear_car_details
    mov.b r3, @r0
    bra car_list_2p_done
    nop
.L_0602F4F4:
    mov.w @r9, r3
    add #0x1, r3
    mov.w r3, @r9
    mov.w @r9, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf car_list_2p_done
    mov #0x1C, r0
    mov.l .L_select_state_0602F520, r3
    mov.b r0, @r3
    /* After player 2's car list. tools/car_pictures.py's code comes back here. */
    .global car_list_2p_done
car_list_2p_done:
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
    .balign 4
.L_menu_state_0602F51C:
    .4byte menu_state
.L_select_state_0602F520:
    .4byte select_state
.L_car_1_colours_0602F524:
    .4byte car_1_colours
.L_car_2_colours_0602F528:
    .4byte car_2_colours
.L_car_page_ticks_0602F52C:
    .4byte car_page_ticks
.L_lit_cycle_speed_0602F530:
    .4byte lit_cycle_speed
.L_select_substep_0602F534:
    .4byte select_substep
.L_start_fade_out_0602F538:
    .4byte start_fade_out
