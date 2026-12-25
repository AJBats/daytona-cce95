/* choose_race_type: CCE's 0602BFB4-0602C2C3
 * The choice of race type (002FC234): up, down, confirm, back. In time attack a held button
 * combination at the confirm loads CSn_GST.PAD, a stored lap to race against, to 0020DF00. */
    .global choose_race_type
choose_race_type:
    mov.l r14, @-r15
    mov #0x2, r4
    mov.l .L_menu_state_0602C048, r6
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x1, r9
    mov.l .L_pool_0602C050, r11
    sts.l pr, @-r15
    mov.l .L_pool_0602C044, r10
    mov.w @(4, r10), r0
    mov.l .L_select_substep_0602C04C, r8
    extu.w r0, r5
    mov.l .L_race_type_ticks_0602C054, r13
    mov.l .L_race_type_mode_0602C058, r14
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602BFFA
    mov #0x0, r12
    cmp/eq #0x1, r0
    bt .L_0602C082
    cmp/eq #0x2, r0
    bf .L_0602BFEE
    bra .L_0602C218
    nop
.L_0602BFEE:
    cmp/eq #0x3, r0
    bf .L_0602BFF6
    bra .L_0602C22E
    nop
.L_0602BFF6:
    bra .L_0602C28A
    nop
.L_0602BFFA:
    mov.b @r6, r0
    cmp/eq #0xB, r0
    bf .L_0602C060
    mov.l .L_race_type_last_0602C05C, r2
    bra .L_0602C064
    mov.b r9, @r2
.L_wpool_0602C006:
    .2byte 0x0384
    .balign 4
.L_clear_nbg2_0602C008:
    .4byte clear_nbg2
.L_pool_0602C00C:
    .4byte SHARED_MODE
.L_pool_0602C010:
    .4byte CHARS_CAR_1
.L_pool_0602C014:
    .4byte MAP_NBG3
.L_pool_0602C018:
    .4byte MAP_NBG3_RIGHT
.L_pool_0602C01C:
    .4byte SELECT_TYPES_SIZE
.L_pool_0602C020:
    .4byte CHARS_TEXT
.L_pool_0602C024:
    .4byte SELECT_TYPES_CHARS
.L_pool_0602C028:
    .4byte XBAND_BOOST_NOTE_SIZE
.L_pool_0602C02C:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602C030:
    .4byte XBAND_BOOST_NOTE_CHARS
.L_pool_0602C034:
    .4byte XBAND_BOOST_NOTE_COLOURS
.L_select_countdown_0602C038:
    .4byte select_countdown
.L_load_start_picture_0602C03C:
    .4byte load_start_picture
.L_link_error_0602C040:
    .4byte link_error
.L_pool_0602C044:
    .4byte main_pads
.L_menu_state_0602C048:
    .4byte menu_state
.L_select_substep_0602C04C:
    .4byte select_substep
.L_pool_0602C050:
    .4byte SHARED_ARCADE_TYPE
.L_race_type_ticks_0602C054:
    .4byte race_type_ticks
.L_race_type_mode_0602C058:
    .4byte race_type_mode
.L_race_type_last_0602C05C:
    .4byte race_type_last
.L_0602C060:
    mov.l .L_race_type_last_0602C0E4, r1
    mov.b r4, @r1
.L_0602C064:
    mov.l .L_pool_0602C0E8, r5
    mov.b @r5, r3
    cmp/ge r4, r3
    bf .L_0602C070
    bra .L_0602C074
    mov.b r4, @r14
.L_0602C070:
    mov.b @r5, r2
    mov.b r2, @r14
.L_0602C074:
    mov.b @r14, r0
    bsr draw_race_types
    mov.b @(r0, r11), r4
    mov.b r9, @r8
    mov.l .L_pool_0602C0EC, r2
    bra .L_0602C28A
    mov.b r12, @r2
.L_0602C082:
    mov.w .L_wpool_0602C0DE, r1
    tst r5, r1
    bt .L_0602C0AC
    mov.l .L_pool_0602C0F0, r3
    mov #0x1, r6
    mov r6, r5
    jsr @r3
    mov #0x0, r4
    mov.b @r14, r0
    mov.b @(r0, r11), r3
    add #-0x1, r3
    mov.b r3, @(r0, r11)
    mov.b @r14, r0
    mov.b @(r0, r11), r3
    cmp/pz r3
    bt .L_0602C0D4
    mov.b @r14, r0
    mov.l .L_race_type_last_0602C0E4, r2
    mov.b @r2, r3
    bra .L_0602C0D4
    mov.b r3, @(r0, r11)
.L_0602C0AC:
    mov.w .L_wpool_0602C0E0, r3
    tst r3, r5
    bt .L_0602C0F4
    mov #0x1, r6
    mov.l .L_pool_0602C0F0, r2
    mov r6, r5
    jsr @r2
    mov #0x0, r4
    mov.b @r14, r0
    mov.b @(r0, r11), r3
    mov.l .L_race_type_last_0602C0E4, r1
    add #0x1, r3
    mov.b r3, @(r0, r11)
    mov.b @r14, r0
    mov.b @r1, r2
    mov.b @(r0, r11), r3
    cmp/gt r2, r3
    bf .L_0602C0D4
    mov.b @r14, r0
    mov.b r12, @(r0, r11)
.L_0602C0D4:
    mov.b @r14, r0
    bsr draw_race_types
    mov.b @(r0, r11), r4
    bra .L_0602C28A
    mov.w r12, @r13
.L_wpool_0602C0DE:
    .2byte 0x1000
.L_wpool_0602C0E0:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_race_type_last_0602C0E4:
    .4byte race_type_last
.L_pool_0602C0E8:
    .4byte SHARED_MODE
.L_pool_0602C0EC:
    .4byte SHARED_DISC_GHOST
.L_pool_0602C0F0:
    .4byte main_play_sound
.L_0602C0F4:
    mov.w @(2, r10), r0
    extu.w r0, r4
    mov.w .L_wpool_0602C198, r2
    tst r4, r2
    bf .L_0602C110
    mov.w .L_wpool_0602C19A, r1
    tst r4, r1
    bf .L_0602C110
    mov.l .L_start_pressed_0602C19C, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bt .L_0602C110
    bra .L_0602C1FC
    nop
.L_0602C110:
    mov.w @(2, r10), r0
    extu.w r0, r4
    mov.w .L_wpool_0602C19A, r3
    tst r4, r3
    bt .L_0602C1D4
    mov.w @r10, r0
    extu.w r0, r0
    tst #0x40, r0
    bt .L_0602C1D4
    mov.w @r10, r0
    extu.w r0, r0
    tst #0x20, r0
    bt .L_0602C1D4
    mov.w @r10, r0
    extu.w r0, r0
    tst #0x10, r0
    bt .L_0602C1D4
    mov.w .L_wpool_0602C198, r3
    tst r4, r3
    bf .L_0602C1D4
    mov.w @r10, r0
    extu.w r0, r0
    tst #0x8, r0
    bf .L_0602C1D4
    mov.w @r10, r0
    extu.w r0, r0
    tst #0x80, r0
    bf .L_0602C1D4
    mov.l .L_pool_0602C1A0, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602C1D4
    mov.l .L_race_type_mode_0602C1A4, r2
    mov.b @r2, r1
    mov.l .L_pool_0602C1A8, r0
    mov.b @(r0, r1), r3
    tst r3, r3
    bf .L_0602C1D4
    mov.l .L_pool_0602C1AC, r2
    mov.b r9, @r2
    mov.l .L_pool_0602C1B0, r11
    mov.l .L_pool_0602C1B4, r14
    mov.l .L_pool_0602C1B8, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_0602C180
    cmp/eq #0x1, r0
    bt .L_0602C186
    cmp/eq #0x2, r0
    bt .L_0602C18C
    cmp/eq #0x3, r0
    bt .L_0602C192
    cmp/eq #0x4, r0
    bt .L_0602C1CC
    bra .L_0602C1D4
    nop
.L_0602C180:
    mov.l .L_cs0_gst_pad_name_0602C1BC, r4
    bra .L_0602C1D0
    mov r11, r5
.L_0602C186:
    mov.l .L_cs1_gst_pad_name_0602C1C0, r4
    bra .L_0602C1D0
    mov r11, r5
.L_0602C18C:
    mov.l .L_cs2_gst_pad_name_0602C1C4, r4
    bra .L_0602C1D0
    mov r11, r5
.L_0602C192:
    mov.l .L_cs3_gst_pad_name_0602C1C8, r4
    bra .L_0602C1D0
    mov r11, r5
.L_wpool_0602C198:
    .2byte 0x0400
.L_wpool_0602C19A:
    .2byte 0x0200
    .balign 4
.L_start_pressed_0602C19C:
    .4byte start_pressed
.L_pool_0602C1A0:
    .4byte SHARED_MODE
.L_race_type_mode_0602C1A4:
    .4byte race_type_mode
.L_pool_0602C1A8:
    .4byte SHARED_ARCADE_TYPE
.L_pool_0602C1AC:
    .4byte SHARED_DISC_GHOST
.L_pool_0602C1B0:
    .4byte DISC_GHOST
.L_pool_0602C1B4:
    .4byte main_load_file
.L_pool_0602C1B8:
    .4byte SHARED_COURSE
.L_cs0_gst_pad_name_0602C1BC:
    .4byte cs0_gst_pad_name
.L_cs1_gst_pad_name_0602C1C0:
    .4byte cs1_gst_pad_name
.L_cs2_gst_pad_name_0602C1C4:
    .4byte cs2_gst_pad_name
.L_cs3_gst_pad_name_0602C1C8:
    .4byte cs3_gst_pad_name
.L_0602C1CC:
    mov.l .L_cs4_gst_pad_name_0602C2A0, r4
    mov r11, r5
.L_0602C1D0:
    jsr @r14
    nop
.L_0602C1D4:
    mov.l .L_pool_0602C2A4, r3
    mov #0x3, r6
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov #0x3, r1
    mov.l .L_flash_count_0602C2B0, r0
    mov.l .L_select_ticks_unused_0602C2A8, r2
    mov.l .L_car_page_comes_back_0602C2AC, r3
    mov.w r12, @r2
    mov.b r12, @r3
    mov r1, r2
    mov.b r1, @r8
    mov.w r12, @r13
    mov.b r12, @r0
    mov.l .L_rival_cycle_speed_0602C2B4, r1
    mov.l .L_lit_cycle_speed_0602C2B8, r3
    mov.l r2, @r1
    bra .L_0602C28A
    mov.l r2, @r3
.L_0602C1FC:
    mov.w @(2, r10), r0
    extu.w r0, r0
    mov.w .L_wpool_0602C29C, r3
    tst r3, r0
    bt .L_0602C28A
    mov #0x0, r6
    mov.l .L_pool_0602C2A4, r2
    mov #0x1, r5
    jsr @r2
    mov r6, r4
    mov.l .L_select_state_0602C2BC, r2
    mov #0x12, r3
    bra .L_0602C28A
    mov.b r3, @r2
.L_0602C218:
    mov.w @r13, r0
    mov #0x55, r2
    add #0x1, r0
    mov.w r0, @r13
    mov.w @r13, r3
    cmp/gt r2, r3
    bf .L_0602C28A
    mov #0x1C, r1
    mov.l .L_select_state_0602C2BC, r3
    bra .L_0602C28A
    mov.b r1, @r3
.L_0602C22E:
    mov #0xA, r2
    mov.w @r13, r0
    add #0x1, r0
    mov.w r0, @r13
    mov.w @r13, r3
    cmp/gt r2, r3
    bf .L_0602C28A
    mov.w r12, @r13
    mov.l .L_flash_count_0602C2B0, r1
    mov.b @r1, r3
    add #0x1, r3
    mov.b r3, @r1
    exts.b r3, r3
    mov #0x3, r1
    cmp/gt r1, r3
    bf .L_0602C28A
    mov.l .L_rival_cycle_speed_0602C2B4, r0
    mov.l .L_lit_cycle_speed_0602C2B8, r3
    mov.l r9, @r0
    mov.l r9, @r3
    mov.b @r6, r0
    cmp/eq #0xB, r0
    bf .L_0602C274
    mov.b r4, @r8
    mov.w r12, @r13
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_start_fade_out_0602C2C0, r1
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_0602C274:
    mov.b @r14, r0
    mov.b @(r0, r11), r0
    cmp/eq #0x2, r0
    bf .L_0602C284
    mov.l .L_select_state_0602C2BC, r2
    mov #0x1A, r1
    bra .L_0602C28A
    mov.b r1, @r2
.L_0602C284:
    mov.l .L_select_state_0602C2BC, r0
    mov #0x16, r2
    mov.b r2, @r0
.L_0602C28A:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602C29C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_cs4_gst_pad_name_0602C2A0:
    .4byte cs4_gst_pad_name
.L_pool_0602C2A4:
    .4byte main_play_sound
.L_select_ticks_unused_0602C2A8:
    .4byte select_ticks_unused
.L_car_page_comes_back_0602C2AC:
    .4byte car_page_comes_back
.L_flash_count_0602C2B0:
    .4byte flash_count
.L_rival_cycle_speed_0602C2B4:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602C2B8:
    .4byte lit_cycle_speed
.L_select_state_0602C2BC:
    .4byte select_state
.L_start_fade_out_0602C2C0:
    .4byte start_fade_out
