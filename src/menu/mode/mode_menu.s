/* mode_menu: CCE's 06029EB4-0602A6E3
 * The menu of six by menu_state: up and down move the cursor (5), a confirmed item flashes (6), its
 * .DAT file loads (7) and its screen runs (A-F: arcade, time attack, 2P, link, records, options). A
 * held button combination at the confirm opens the secret cars, one level at a time, and saves. */
    .global mode_menu
mode_menu:
    mov.l r14, @-r15
    mov #0x14, r5
    mov.l .L_pool_06029EFC, r4
    mov #0x0, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_pool_06029EF8, r3
    mov.w @(4, r3), r0
    mov.l .L_pool_06029F00, r8
    mov.w r0, @r15
    mov.l .L_secret_cars_open_06029F04, r9
    mov.l .L_menu_state_06029F08, r10
    mov.l .L_mode_blend_06029F0C, r11
    mov.l .L_menu_ticks_06029F10, r12
    mov.l .L_mode_cursor_06029F14, r13
    mov.b @r10, r0
    mov #0x10, r1
    cmp/hs r1, r0
    bf .L_06029EEA
    bra .L_0602A658
    nop
.L_06029EEA:
    shll r0
    mov r0, r1
    mova DAT_06029F18, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06029EF6:
    .2byte 0xFFFF
    .balign 4
.L_pool_06029EF8:
    .4byte main_pads
.L_pool_06029EFC:
    .4byte main_reset_leaves_game
.L_pool_06029F00:
    .4byte SHARED_CARS_OPEN
.L_secret_cars_open_06029F04:
    .4byte secret_cars_open
.L_menu_state_06029F08:
    .4byte menu_state
.L_mode_blend_06029F0C:
    .4byte mode_blend
.L_menu_ticks_06029F10:
    .4byte menu_ticks
.L_mode_cursor_06029F14:
    .4byte mode_cursor
    .balign 4
DAT_06029F18:
    .2byte .L_06029F38 - .L_base_06029EF6
    .2byte .L_0602A658 - .L_base_06029EF6
    .2byte .L_0602A658 - .L_base_06029EF6
    .2byte .L_0602A01C - .L_base_06029EF6
    .2byte .L_0602A0B8 - .L_base_06029EF6
    .2byte .L_0602A1CA - .L_base_06029EF6
    .2byte .L_0602A4AA - .L_base_06029EF6
    .2byte .L_0602A4FA - .L_base_06029EF6
    .2byte .L_0602A590 - .L_base_06029EF6
    .2byte .L_0602A64C - .L_base_06029EF6
    .2byte .L_0602A110 - .L_base_06029EF6
    .2byte .L_0602A110 - .L_base_06029EF6
    .2byte .L_0602A110 - .L_base_06029EF6
    .2byte .L_0602A110 - .L_base_06029EF6
    .2byte .L_0602A126 - .L_base_06029EF6
    .2byte .L_0602A1B4 - .L_base_06029EF6
.L_06029F38:
    mov.l .L_rival_cycle_speed_06029FF4, r1
    mov #0x1, r2
    mov.l .L_lit_cycle_speed_06029FF8, r0
    mov.l r2, @r1
    mov.l r2, @r0
    mov.b r14, @r4
    mov.l .L_mode_blend_high_06029FFC, r3
    mov.w r5, @r3
    mov.w r14, @r11
    mov.l .L_pool_0602A000, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_pool_0602A004, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06029F68
    cmp/eq #0x1, r0
    bt .L_06029F8C
    cmp/eq #0x2, r0
    bt .L_06029FD4
    cmp/eq #0x3, r0
    bt .L_06029F68
    bra .L_0602A658
    nop
.L_06029F68:
    mov.l .L_pool_0602A008, r2
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov.l .L_pool_0602A00C, r2
    mov.b @r2, r3
    add #0xA, r3
    bsr draw_modes
    mov.b r3, @r13
    mov.b @r13, r4
    bsr highlight_mode
    add #-0xA, r4
    mov #0x5, r2
    mov.l .L_mode_wait_ticks_0602A010, r3
    mov.b r2, @r10
    bra .L_0602A658
    mov.l r14, @r3
.L_06029F8C:
    mov.w r14, @r12
    mov.l .L_pool_0602A00C, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bf .L_06029F9E
    mov #0xD, r0
    mov.b r0, @r13
    bra .L_06029FA6
    mov.b r0, @r10
.L_06029F9E:
    mov.b @r2, r1
    add #0xA, r1
    mov.b r1, @r13
    mov.b r1, @r10
.L_06029FA6:
    mov.l .L_select_state_0602A014, r3
    bsr make_select_colours
    mov.b r14, @r3
    mov.l .L_pool_0602A00C, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bf .L_06029FB8
    bra .L_06029FC2
    mov.b r14, @r9
.L_06029FB8:
    mov.b @r2, r0
    cmp/eq #0x3, r0
    bt .L_06029FC2
    mov.b @r8, r3
    mov.b r3, @r9
.L_06029FC2:
    mov.l .L_mode_blend_high_06029FFC, r1
    mov.w @r11, r3
    mov.w @r1, r2
    mov.l .L_pool_0602A018, r0
    extu.w r2, r2
    shll8 r2
    or r3, r2
    bra .L_0602A658
    mov.w r2, @r0
.L_06029FD4:
    mov.w r14, @r12
    mov #0xE, r4
    mov.l .L_select_state_0602A014, r2
    mov.b r4, @r10
    mov.b r14, @r2
    mov.b r4, @r13
    mov.l .L_mode_blend_high_06029FFC, r0
    mov.w @r0, r1
    mov.w @r11, r3
    extu.w r1, r1
    shll8 r1
    or r3, r1
    mov.l .L_pool_0602A018, r3
    bra .L_0602A658
    mov.w r1, @r3
    .2byte 0xFFFF
    .balign 4
.L_rival_cycle_speed_06029FF4:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_06029FF8:
    .4byte lit_cycle_speed
.L_mode_blend_high_06029FFC:
    .4byte mode_blend_high
.L_pool_0602A000:
    .4byte main_set_pad_repeat
.L_pool_0602A004:
    .4byte SHARED_CAME_FROM
.L_pool_0602A008:
    .4byte main_play_sound
.L_pool_0602A00C:
    .4byte SHARED_MODE
.L_mode_wait_ticks_0602A010:
    .4byte mode_wait_ticks
.L_select_state_0602A014:
    .4byte select_state
.L_pool_0602A018:
    .4byte VDP2_CCRNB
.L_0602A01C:
    mov.l .L_mode_blend_high_0602A144, r2
    mov.w r5, @r2
    mov.w r14, @r11
    mov.l .L_pool_0602A148, r1
    jsr @r1
    mov #0x0, r4
    mov.l .L_clear_layers_0602A14C, r3
    jsr @r3
    nop
    bsr draw_modes
    nop
    mov #0x10, r6
    mov.l .L_pool_0602A150, r4
    mov.w r14, @r12
    mov.l .L_load_colours_0602A154, r3
    jsr @r3
    mov r6, r5
    mov #0x10, r6
    mov.l .L_pool_0602A150, r4
    mov.l .L_load_colours_0602A154, r2
    jsr @r2
    mov #0x20, r5
    mov.w .L_wpool_0602A13C, r6
    mov.l .L_pool_0602A158, r4
    mov.l .L_load_colours_0602A154, r3
    jsr @r3
    mov r6, r5
    mov.l .L_pool_0602A15C, r2
    mov.l .L_pool_0602A160, r5
    mov.l .L_pool_0602A164, r4
    mov.l .L_copy_bytes_0602A168, r3
    jsr @r3
    mov.l @r2, r6
    mov.w .L_wpool_0602A13C, r2
    mov.l .L_pool_0602A160, r7
    mov.l .L_pool_0602A16C, r6
    mov.l .L_pool_0602A170, r5
    mov.l .L_pool_0602A174, r4
    mov.l .L_put_full_map_0602A178, r3
    jsr @r3
    mov.l r2, @-r15
    add #0x4, r15
    mov.b @r13, r4
    bsr highlight_mode
    add #-0xA, r4
    mov r14, r5
    mov.l .L_mode_blend_high_0602A144, r2
    mov.w @r2, r3
    mov.w @r11, r1
    extu.w r3, r3
    mov.l .L_pool_0602A17C, r0
    shll8 r3
    mov.l .L_pool_0602A184, r2
    or r1, r3
    mov.w r3, @r0
    mov #0xD, r1
    mov.l .L_pool_0602A180, r3
    mov.w r1, @r3
    mov.l .L_pool_0602A188, r1
    mov.w r2, @r1
    mov.l .L_set_nbg3_scroll_0602A18C, r2
    jsr @r2
    mov r14, r4
    mov r14, r5
    mov.w .L_wpool_0602A13E, r3
    mov.l .L_pool_0602A190, r2
    mov.w .L_wpool_0602A140, r6
    mov r3, r7
    mov.w r3, @r2
    mov.l .L_set_window_0602A194, r3
    jsr @r3
    mov r14, r4
    mov.l .L_start_fade_in_0602A198, r2
    jsr @r2
    nop
    mov #0x4, r3
    bra .L_0602A658
    mov.b r3, @r10
.L_0602A0B8:
    mov.w @r12, r1
    add #0x1, r1
    mov.w r1, @r12
    mov.w @r12, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf/s .L_0602A0D0
    mov #0x1, r3
    mov.l .L_mode_wait_ticks_0602A19C, r2
    mov #0x5, r1
    mov.b r1, @r10
    mov.l r14, @r2
.L_0602A0D0:
    mov.l .L_mode_fade_speed_0602A1A0, r1
    mov.w r3, @r1
    mov.w @r11, r2
    tst r2, r2
    bf .L_0602A0F0
    add #0x4, r15
    mov.l .L_start_mode_fade_out_0602A1A4, r3
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_0602A0F0:
    mov.w @r11, r0
    cmp/eq #0x1F, r0
    bt .L_0602A0FA
    bra .L_0602A658
    nop
.L_0602A0FA:
    add #0x4, r15
    mov.l .L_start_mode_fade_in_0602A1A8, r2
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602A110:
    mov.l .L_select_step_0602A1AC, r2
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602A126:
    add #0x4, r15
    mov.l .L_records_step_0602A1B0, r2
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_wpool_0602A13C:
    .2byte 0x0100
.L_wpool_0602A13E:
    .2byte 0x01E0
.L_wpool_0602A140:
    .2byte 0x02BF
    .2byte 0xFFFF
    .balign 4
.L_mode_blend_high_0602A144:
    .4byte mode_blend_high
.L_pool_0602A148:
    .4byte main_set_pad_repeat
.L_clear_layers_0602A14C:
    .4byte clear_layers
.L_pool_0602A150:
    .4byte TITLED_MODES_COLOURS
.L_load_colours_0602A154:
    .4byte load_colours
.L_pool_0602A158:
    .4byte TITLED_TITLE_COLOURS
.L_pool_0602A15C:
    .4byte TITLED_TITLE_SIZE
.L_pool_0602A160:
    .4byte CHARS_BACK
.L_pool_0602A164:
    .4byte TITLED
.L_copy_bytes_0602A168:
    .4byte copy_bytes
.L_pool_0602A16C:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602A170:
    .4byte MAP_NBG0
.L_pool_0602A174:
    .4byte TITLED_TITLE_MAP
.L_put_full_map_0602A178:
    .4byte put_full_map
.L_pool_0602A17C:
    .4byte VDP2_CCRNB
.L_pool_0602A180:
    .4byte VDP2_BGON
.L_pool_0602A184:
    .4byte 0x0000C000
.L_pool_0602A188:
    .4byte VDP2_PNCN3
.L_set_nbg3_scroll_0602A18C:
    .4byte set_nbg3_scroll
.L_pool_0602A190:
    .4byte VDP2_WPEY1
.L_set_window_0602A194:
    .4byte set_window
.L_start_fade_in_0602A198:
    .4byte start_fade_in
.L_mode_wait_ticks_0602A19C:
    .4byte mode_wait_ticks
.L_mode_fade_speed_0602A1A0:
    .4byte mode_fade_speed
.L_start_mode_fade_out_0602A1A4:
    .4byte start_mode_fade_out
.L_start_mode_fade_in_0602A1A8:
    .4byte start_mode_fade_in
.L_select_step_0602A1AC:
    .4byte select_step
.L_records_step_0602A1B0:
    .4byte records_step
.L_0602A1B4:
    mov.l .L_options_step_0602A294, r2
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602A1CA:
    mov #0xA, r2
    mov.l .L_mode_wait_ticks_0602A298, r0
    mov.l @r0, r1
    cmp/hi r2, r1
    bf .L_0602A1FA
    mov.l .L_mode_fade_speed_0602A29C, r1
    mov #0x1, r3
    mov.w r3, @r1
    mov.w @r11, r0
    tst r0, r0
    bf .L_0602A1EA
    mov.l .L_start_mode_fade_out_0602A2A0, r3
    jsr @r3
    nop
    bra .L_0602A206
    nop
.L_0602A1EA:
    mov.w @r11, r0
    cmp/eq #0x1F, r0
    bf .L_0602A206
    mov.l .L_start_mode_fade_in_0602A2A4, r3
    jsr @r3
    nop
    bra .L_0602A206
    nop
.L_0602A1FA:
    mov.l .L_write_mode_fade_0602A2A8, r3
    jsr @r3
    nop
    mov.w r14, @r11
    mov.l .L_mode_fade_0602A2AC, r2
    mov.b r14, @r2
.L_0602A206:
    mov.w @r15, r4
    mov.w .L_wpool_0602A290, r3
    extu.w r4, r4
    tst r4, r3
    bt .L_0602A24A
    mov.l .L_mode_wait_ticks_0602A298, r2
    mov #0x1, r6
    mov.l .L_pool_0602A2B0, r3
    mov r6, r5
    mov.l r14, @r2
    jsr @r3
    mov #0x0, r4
    mov.b @r13, r2
    add #-0x1, r2
    mov.b r2, @r13
    mov.b @r13, r0
    cmp/eq #0xC, r0
    bf .L_0602A23A
    bsr pad_type_or_0
    mov #0x1, r4
    exts.b r0, r0
    tst r0, r0
    bf .L_0602A23A
    mov.b @r13, r3
    add #-0x1, r3
    mov.b r3, @r13
.L_0602A23A:
    mov #0xA, r3
    mov.b @r13, r2
    cmp/ge r3, r2
    bt .L_0602A246
    mov #0xF, r1
    mov.b r1, @r13
.L_0602A246:
    bra .L_0602A286
    nop
.L_0602A24A:
    mov.w .L_wpool_0602A292, r3
    tst r3, r4
    bt .L_0602A2B4
    mov.l .L_mode_wait_ticks_0602A298, r2
    mov #0x1, r6
    mov.l .L_pool_0602A2B0, r1
    mov r6, r5
    mov.l r14, @r2
    jsr @r1
    mov #0x0, r4
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
    mov.b @r13, r0
    cmp/eq #0xC, r0
    bf .L_0602A27A
    bsr pad_type_or_0
    mov #0x1, r4
    exts.b r0, r0
    tst r0, r0
    bf .L_0602A27A
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
.L_0602A27A:
    mov #0xF, r3
    mov.b @r13, r2
    cmp/gt r3, r2
    bf .L_0602A286
    mov #0xA, r1
    mov.b r1, @r13
.L_0602A286:
    mov.b @r13, r4
    bsr highlight_mode
    add #-0xA, r4
    bra .L_0602A4A0
    nop
.L_wpool_0602A290:
    .2byte 0x1000
.L_wpool_0602A292:
    .2byte 0x2000
    .balign 4
.L_options_step_0602A294:
    .4byte options_step
.L_mode_wait_ticks_0602A298:
    .4byte mode_wait_ticks
.L_mode_fade_speed_0602A29C:
    .4byte mode_fade_speed
.L_start_mode_fade_out_0602A2A0:
    .4byte start_mode_fade_out
.L_start_mode_fade_in_0602A2A4:
    .4byte start_mode_fade_in
.L_write_mode_fade_0602A2A8:
    .4byte write_mode_fade
.L_mode_fade_0602A2AC:
    .4byte mode_fade
.L_pool_0602A2B0:
    .4byte main_play_sound
.L_0602A2B4:
    mov.l .L_pool_0602A374, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602A36C, r2
    extu.w r0, r4
    tst r4, r2
    bf .L_0602A2D0
    mov.w .L_wpool_0602A36E, r1
    tst r4, r1
    bf .L_0602A2D0
    mov.w .L_wpool_0602A370, r2
    tst r4, r2
    bf .L_0602A2D0
    bra .L_0602A468
    nop
.L_0602A2D0:
    mov.l .L_pool_0602A378, r1
    mov #0x3, r3
    mov.b r3, @r1
    mov.b @r13, r0
    cmp/eq #0xD, r0
    bf .L_0602A2F2
    mov.l .L_pool_0602A37C, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602A2EA
    bra .L_0602A3C4
    mov.b r14, @r9
.L_0602A2EA:
    mov.l .L_pool_0602A380, r0
    mov.b @r0, r2
    bra .L_0602A3C4
    mov.b r2, @r9
.L_0602A2F2:
    mov.l .L_link_close_0602A384, r3
    jsr @r3
    nop
    mov.b @r8, r1
    mov.b r1, @r9
    mov.l .L_pool_0602A374, r4
    mov.w @r4, r4
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_0602A332
    mov #0x1F, r6
    extu.w r4, r0
    tst #0x8, r0
    bt .L_0602A332
    extu.w r4, r0
    tst #0x80, r0
    bt .L_0602A332
    extu.w r4, r0
    tst #0x20, r0
    bt .L_0602A332
    extu.w r4, r0
    tst #0x10, r0
    bt .L_0602A332
    extu.w r4, r0
    tst #0x40, r0
    bf .L_0602A332
    mov.l .L_pool_0602A388, r2
    mov #0x3, r3
    mov.b r3, @r8
    bra .L_0602A362
    mov.b r3, @r9
.L_0602A332:
    mov.b @r8, r5
    extu.b r5, r0
    cmp/eq #0x1, r0
    bf/s .L_0602A394
    mov r0, r5
    extu.w r4, r0
    tst #0x8, r0
    bt .L_0602A394
    extu.w r4, r0
    tst #0x80, r0
    bf .L_0602A394
    extu.w r4, r0
    tst #0x40, r0
    bt .L_0602A394
    extu.w r4, r0
    tst #0x10, r0
    bt .L_0602A394
    extu.w r4, r0
    tst #0x20, r0
    bf .L_0602A394
    mov #0x2, r3
    mov.l .L_pool_0602A38C, r2
    mov.b r3, @r8
    mov.b r3, @r9
.L_0602A362:
    mov.l .L_write_save_0602A390, r3
    jsr @r3
    mov.b r6, @r2
    bra .L_0602A3C4
    nop
.L_wpool_0602A36C:
    .2byte 0x0400
.L_wpool_0602A36E:
    .2byte 0x0200
.L_wpool_0602A370:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A374:
    .4byte main_pads
.L_pool_0602A378:
    .4byte SHARED_CAME_FROM
.L_pool_0602A37C:
    .4byte main_xband_on
.L_pool_0602A380:
    .4byte SHARED_LINK_CARS_OPEN
.L_link_close_0602A384:
    .4byte link_close
.L_pool_0602A388:
    .4byte SHARED_WON_CAR_9
.L_pool_0602A38C:
    .4byte SHARED_WON_SKILL_2
.L_write_save_0602A390:
    .4byte write_save
.L_0602A394:
    tst r5, r5
    bf .L_0602A3C4
    extu.w r4, r0
    tst #0x8, r0
    bf .L_0602A3C4
    extu.w r4, r0
    tst #0x80, r0
    bt .L_0602A3C4
    extu.w r4, r0
    tst #0x40, r0
    bt .L_0602A3C4
    extu.w r4, r0
    tst #0x10, r0
    bt .L_0602A3C4
    extu.w r4, r0
    tst #0x20, r0
    bt .L_0602A3C4
    mov #0x1, r3
    mov.l .L_pool_0602A434, r2
    mov.b r3, @r8
    mov.b r3, @r9
    mov.l .L_write_save_0602A438, r3
    jsr @r3
    mov.b r6, @r2
.L_0602A3C4:
    mov.l .L_pool_0602A43C, r2
    mov #0x3, r6
    mov #0x1, r5
    jsr @r2
    mov #0x0, r4
    mov #0x6, r3
    mov.l .L_mode_fade_speed_0602A440, r2
    mov.w r3, @r2
    mov.w r14, @r11
    mov.b @r13, r4
    bsr cover_mode
    add #-0xA, r4
    mov.l .L_flash_count_0602A444, r3
    mov #0x6, r2
    mov.b r2, @r10
    mov.w r14, @r12
    mov.b r14, @r3
    mov.l .L_pool_0602A448, r12
    mov.l .L_pool_0602A44C, r14
    /* == Ultimate: car_pictures == */
    /* The '95 cars' pictures (PICS95.BIN, tools/car_pictures.py) load with */
    /* each car-select screen file, into work RAM 060B0000-060ECFFF, which is */
    /* free in the menus. The menu starts the screen's load through the kernel's */
    /* queued loader (06005C10) at 0602A42A; it queues the pictures after it for */
    /* the four car-select screens. The car-select program's start loads its */
    /* screen with the loader that waits (060058B4) at 06028200; it loads the */
    /* pictures after it. Both dispatches on the screen are rewritten shorter */
    /* to make room. The file's name goes in the old secret car picture case's */
    /* literals (0602FA84-0602FA8F), which nothing reads now. */
    mov.b @r13, r0  /* 10-15: ARC, TA, TWO_P, LINK, REC, OPT */
    add #-0xA, r0
    mov #0x6, r1
    cmp/hs r1, r0
    bt .L_0602A418
    add #0x2, r0  /* their names from 0602A450: REC, OPT, ARC, TA, TWO_P, LINK */
    cmp/hs r1, r0
    bf .L_0602A3FC
    add #-0x6, r0
.L_0602A3FC:
    shll2 r0
    mov.l .L_DAT_0602A450_0602A41C, r1
    mov.l @(r0, r1), r4
    jsr @r12
    mov r14, r5
    mov.b @r13, r0
    add #-0xA, r0
    mov #0x4, r1
    cmp/hs r1, r0
    bt .L_0602A418  /* Records and Options have no cars */
    mov.l .L_DAT_0602FA84_0602A420, r4
    mov.l .L_pool_0602A424, r5
    jsr @r12
    nop
.L_0602A418:
    bra .L_0602A4A0
    nop
    .balign 4
.L_DAT_0602A450_0602A41C:
    .4byte DAT_0602A450
.L_DAT_0602FA84_0602A420:
    .4byte DAT_0602FA84
.L_pool_0602A424:
    .4byte PICS95
    .balign 4
.L_pool_0602A434:
    .4byte SHARED_WON_SKILL_1
.L_write_save_0602A438:
    .4byte write_save
.L_pool_0602A43C:
    .4byte main_play_sound
.L_mode_fade_speed_0602A440:
    .4byte mode_fade_speed
.L_flash_count_0602A444:
    .4byte flash_count
.L_pool_0602A448:
    .4byte main_queue_file
.L_pool_0602A44C:
    .4byte MODE_FILE
DAT_0602A450:
    .4byte rec_dat_name_1140
    .4byte opt_dat_name
    .4byte arc_dat_name_1150
    .4byte ta_dat_name_1158
    .4byte two_p_dat_name_1160
.L_link_dat_name_116C_0602A464:
    .4byte link_dat_name_116C
.L_0602A468:
    mov.l .L_pool_0602A560, r3
    mov.w @(2, r3), r0
    mov.w .L_wpool_0602A55A, r2
    extu.w r0, r0
    tst r2, r0
    bf .L_0602A47E
    mov.w .L_wpool_0602A55C, r1
    mov.l .L_mode_wait_ticks_0602A564, r3
    mov.l @r3, r0
    cmp/hi r1, r0
    bf .L_0602A4A0
.L_0602A47E:
    mov #0x0, r6
    mov.l .L_pool_0602A568, r3
    mov #0x1, r5
    jsr @r3
    mov r6, r4
    mov.l .L_pool_0602A56C, r2
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov.l .L_start_fade_out_0602A570, r3
    jsr @r3
    mov.w r14, @r12
    mov.l .L_pool_0602A574, r3
    mov #0x8, r2
    mov.b r2, @r10
    mov.b r14, @r3
.L_0602A4A0:
    mov.l .L_mode_wait_ticks_0602A564, r2
    mov.l @r2, r1
    add #0x1, r1
    bra .L_0602A658
    mov.l r1, @r2
.L_0602A4AA:
    mov.w @r11, r2
    tst r2, r2
    bf .L_0602A4BA
    mov.l .L_start_mode_fade_out_0602A578, r1
    jsr @r1
    nop
    bra .L_0602A4C6
    nop
.L_0602A4BA:
    mov.w @r11, r0
    cmp/eq #0x1F, r0
    bf .L_0602A4C6
    mov.l .L_start_mode_fade_in_0602A57C, r1
    jsr @r1
    nop
.L_0602A4C6:
    mov.w @r12, r3
    add #0x1, r3
    mov.w r3, @r12
    mov.w @r12, r2
    mov #0xA, r3
    extu.w r2, r2
    cmp/gt r3, r2
    bt .L_0602A4DA
    bra .L_0602A658
    nop
.L_0602A4DA:
    mov.w r14, @r12
    mov.l .L_flash_count_0602A580, r1
    mov.b @r1, r2
    add #0x1, r2
    exts.b r2, r0
    mov.b r2, @r1
    cmp/eq #0x3, r0
    bt .L_0602A4EE
    bra .L_0602A658
    nop
.L_0602A4EE:
    mov.l .L_start_fade_out_0602A570, r1
    jsr @r1
    nop
    mov #0x7, r3
    bra .L_0602A658
    mov.b r3, @r10
.L_0602A4FA:
    mov.w @r12, r1
    add #0x1, r1
    mov.w r1, @r12
    mov.w @r12, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602A51E
    mov.l .L_pool_0602A584, r1
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_0602A51E:
    mov #0x55, r1
    mov.w @r12, r2
    extu.w r2, r2
    cmp/gt r1, r2
    bt .L_0602A52C
    bra .L_0602A658
    nop
.L_0602A52C:
    mov.l .L_pool_0602A588, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_0602A53A
    bra .L_0602A658
    nop
.L_0602A53A:
    mov #0x56, r2
    mov.w r2, @r12
    mov.b @r13, r3
    mov.l .L_select_state_0602A58C, r2
    mov.b r3, @r10
    mov.b r14, @r2
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra make_select_colours
    mov.l @r15+, r14
.L_wpool_0602A55A:
    .2byte 0x0100
.L_wpool_0602A55C:
    .2byte 0x4650
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A560:
    .4byte main_pads
.L_mode_wait_ticks_0602A564:
    .4byte mode_wait_ticks
.L_pool_0602A568:
    .4byte main_play_sound
.L_pool_0602A56C:
    .4byte main_stop_sound
.L_start_fade_out_0602A570:
    .4byte start_fade_out
.L_pool_0602A574:
    .4byte SHARED_CAME_FROM
.L_start_mode_fade_out_0602A578:
    .4byte start_mode_fade_out
.L_start_mode_fade_in_0602A57C:
    .4byte start_mode_fade_in
.L_flash_count_0602A580:
    .4byte flash_count
.L_pool_0602A584:
    .4byte main_load_queued_files
.L_pool_0602A588:
    .4byte main_files_loading
.L_select_state_0602A58C:
    .4byte select_state
.L_0602A590:
    mov.w @r12, r0
    add #0x1, r0
    mov.w r0, @r12
    mov.w @r12, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602A658
    mov #0x1, r1
    mov.l .L_link_close_0602A674, r2
    jsr @r2
    mov.b r1, @r4
    mov #0x3, r2
    mov.l .L_mode_fade_speed_0602A67C, r1
    mov.l .L_title_state_0602A678, r3
    mov.b r14, @r3
    mov.w r2, @r1
    mov.b r14, @r10
    mov.l .L_select_state_0602A680, r2
    mov.l .L_clear_layers_0602A684, r3
    jsr @r3
    mov.b r14, @r2
    mov.l .L_pool_0602A688, r1
    mov.w .L_wpool_0602A66C, r3
    mov.w r14, @r1
    mov.l .L_pool_0602A68C, r7
    mov.l .L_pool_0602A690, r6
    mov.l .L_pool_0602A694, r5
    mov.l .L_pool_0602A698, r4
    mov.l .L_put_full_map_0602A69C, r2
    jsr @r2
    mov.l r3, @-r15
    mov.l .L_pool_0602A6A0, r3
    mov.l .L_pool_0602A6A4, r5
    mov.l .L_pool_0602A6A8, r4
    mov.l .L_copy_bytes_0602A6AC, r2
    jsr @r2
    mov.l @r3, r6
    mov #0x30, r3
    mov.l .L_pool_0602A6A4, r2
    mov #0x4, r1
    mov.l .L_pool_0602A6B0, r5
    mov #0x23, r7
    mov.l .L_pool_0602A6B4, r4
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x1E, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602A6B8, r2
    jsr @r2
    mov #0x1C, r6
    mov #0x10, r6
    mov.l .L_pool_0602A6BC, r4
    mov.l .L_load_colours_0602A6C0, r3
    jsr @r3
    mov #0x30, r5
    mov.w .L_wpool_0602A66C, r6
    mov.l .L_pool_0602A6C4, r4
    mov.l .L_load_colours_0602A6C0, r2
    jsr @r2
    mov r6, r5
    mov #0x0, r5
    mov.l .L_set_window_0602A6C8, r3
    mov.w .L_wpool_0602A66E, r7
    mov.w .L_wpool_0602A670, r6
    jsr @r3
    mov r5, r4
    mov r14, r5
    mov.l .L_set_nbg0_scroll_0602A6CC, r2
    jsr @r2
    mov r14, r4
    mov r14, r5
    mov.l .L_set_nbg1_scroll_y_0602A6D0, r3
    jsr @r3
    mov r14, r4
    mov r14, r5
    mov.l .L_set_nbg2_scroll_0602A6D4, r2
    jsr @r2
    mov r14, r4
    mov r14, r5
    mov.l .L_set_nbg3_scroll_0602A6D8, r3
    jsr @r3
    mov r14, r4
    add #0x18, r15
    mov.l .L_start_fade_in_0602A6DC, r2
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602A64C:
    mov.l .L_pool_0602A6E0, r1
    mov.b @r1, r2
    mov.l .L_select_state_0602A680, r0
    add #0xA, r2
    mov.b r2, @r10
    mov.b r14, @r0
.L_0602A658:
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
.L_wpool_0602A66C:
    .2byte 0x0100
.L_wpool_0602A66E:
    .2byte 0x01E0
.L_wpool_0602A670:
    .2byte 0x02C0
    .2byte 0xFFFF
    .balign 4
.L_link_close_0602A674:
    .4byte link_close
.L_title_state_0602A678:
    .4byte title_state
.L_mode_fade_speed_0602A67C:
    .4byte mode_fade_speed
.L_select_state_0602A680:
    .4byte select_state
.L_clear_layers_0602A684:
    .4byte clear_layers
.L_pool_0602A688:
    .4byte VDP2_CCRNA
.L_pool_0602A68C:
    .4byte CHARS_BACK
.L_pool_0602A690:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602A694:
    .4byte MAP_NBG0
.L_pool_0602A698:
    .4byte TITLED_TITLE_MAP
.L_put_full_map_0602A69C:
    .4byte put_full_map
.L_pool_0602A6A0:
    .4byte TITLED_PRESS_START_SIZE
.L_pool_0602A6A4:
    .4byte CHARS_TEXT
.L_pool_0602A6A8:
    .4byte TITLED_PRESS_START_CHARS
.L_copy_bytes_0602A6AC:
    .4byte copy_bytes
.L_pool_0602A6B0:
    .4byte MAP_NBG2
.L_pool_0602A6B4:
    .4byte TITLED_PRESS_START_MAP
.L_draw_picture_0602A6B8:
    .4byte draw_picture
.L_pool_0602A6BC:
    .4byte TITLED_PRESS_START_COLOURS
.L_load_colours_0602A6C0:
    .4byte load_colours
.L_pool_0602A6C4:
    .4byte TITLED_TITLE_COLOURS
.L_set_window_0602A6C8:
    .4byte set_window
.L_set_nbg0_scroll_0602A6CC:
    .4byte set_nbg0_scroll
.L_set_nbg1_scroll_y_0602A6D0:
    .4byte set_nbg1_scroll_y
.L_set_nbg2_scroll_0602A6D4:
    .4byte set_nbg2_scroll
.L_set_nbg3_scroll_0602A6D8:
    .4byte set_nbg3_scroll
.L_start_fade_in_0602A6DC:
    .4byte start_fade_in
.L_pool_0602A6E0:
    .4byte SHARED_MODE
