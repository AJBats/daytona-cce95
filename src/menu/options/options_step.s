/* options_step: CCE's 060306FC-06030D0F
 * The options by select_state: loads the page, thirteen rows (cursor 0A-16), left and right change a
 * value, the last four rows open the sound page, the controller page and our ultimate_page, and
 * leave. Saves on leaving. */
    .global options_step
options_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06030764, r5
    add #-0x14, r15
    mov.l .L_save_output_setting_06030768, r10
    mov.w @(4, r5), r0
    mov.l .L_options_ticks_0603076C, r8
    extu.w r0, r4
    mov.l .L_pool_06030770, r13
    mov.l .L_option_value_06030774, r11
    mov.l .L_option_cursor_06030778, r14
    mov.l .L_select_state_0603077C, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06030780
    cmp/eq #0x3, r0
    bf .L_0603072E
    bra .L_06030A4C
    nop
.L_0603072E:
    cmp/eq #0x5, r0
    bf .L_06030736
    bra .L_06030AC0
    nop
.L_06030736:
    cmp/eq #0x6, r0
    bf .L_0603073E
    bra .L_06030C3E
    nop
.L_0603073E:
    cmp/eq #0x13, r0
    bf .L_06030746
    bra .L_06030C60
    nop
.L_06030746:
    cmp/eq #0x14, r0
    bf .L_0603074E
    bra .L_06030C74
    nop
.L_0603074E:
    /* == Ultimate: ultimate_settings == */
    cmp/eq #0x15, r0
    bf .L_not_ultimate_page
    bra .L_ultimate_page
    nop
.L_not_ultimate_page:
    cmp/eq #0x16, r0
    bf .L_06030756
    bra .L_06030C88
    nop
.L_06030756:
    cmp/eq #0x17, r0
    bf .L_0603075E
    bra .L_06030CA8
    nop
.L_0603075E:
    bra .L_06030CCE
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_06030764:
    .4byte main_pads
.L_save_output_setting_06030768:
    .4byte save_output_setting
.L_options_ticks_0603076C:
    .4byte options_ticks
.L_pool_06030770:
    .4byte main_play_sound
.L_option_value_06030774:
    .4byte option_value
.L_option_cursor_06030778:
    .4byte option_cursor
.L_select_state_0603077C:
    .4byte select_state
.L_06030780:
    mov.l .L_pool_060308C4, r2
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov #0x1, r6
    mov #0x0, r5
    jsr @r13
    mov r5, r4
    mov.l .L_pool_060308C8, r3
    mov.l .L_pool_060308CC, r2
    jsr @r2
    mov.b @r3, r4
    jsr @r10
    nop
    mov.l .L_pool_060308D0, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x13, r0
    bf .L_060307AE
    mov.l .L_pool_060308D4, r2
    jsr @r2
    mov #0x19, r4
.L_060307AE:
    mov.l .L_clear_layers_060308D8, r3
    jsr @r3
    nop
    mov.w .L_wpool_060308B2, r7
    mov #0x0, r5
    mov.l .L_set_window_060308DC, r2
    mov.w .L_wpool_060308B4, r6
    jsr @r2
    mov r5, r4
    mov.l .L_pool_060308E0, r2
    mov #0x0, r3
    mov.w .L_wpool_060308B2, r1
    mov.w r3, @r2
    mov.l .L_pool_060308E4, r0
    mov.w r1, @r0
    mov.l .L_pool_060308E8, r1
    mov.w r3, @r1
    mov.w .L_wpool_060308B6, r2
    mov.l .L_pool_060308EC, r7
    mov.l .L_pool_060308F0, r6
    mov.l .L_pool_060308F4, r5
    mov.l .L_pool_060308F8, r4
    mov.l .L_put_full_map_060308FC, r3
    jsr @r3
    mov.l r2, @-r15
    mov.w .L_wpool_060308B6, r6
    add #0x4, r15
    mov.l .L_pool_06030900, r4
    mov.l .L_load_colours_06030904, r2
    jsr @r2
    mov r6, r5
    mov.w .L_wpool_060308B8, r5
    mov.l .L_pool_06030908, r4
    mov.l .L_load_colours_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov.l .L_pool_0603090C, r2
    mov.l .L_pool_060308EC, r5
    mov.l .L_pool_06030910, r4
    mov.l .L_copy_bytes_06030914, r3
    jsr @r3
    mov.l @r2, r6
    mov.l .L_pool_06030918, r2
    mov.l .L_pool_0603091C, r5
    mov.l .L_pool_06030920, r4
    mov.l .L_copy_bytes_06030914, r3
    jsr @r3
    mov.l @r2, r6
    mov #0x10, r6
    mov.l .L_pool_06030924, r4
    mov.l .L_load_colours_06030904, r2
    jsr @r2
    mov r6, r5
    mov.w .L_wpool_060308BA, r5
    mov.l .L_pool_06030928, r4
    mov.l .L_load_colours_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov.w .L_wpool_060308BC, r5
    mov.l .L_pool_0603092C, r4
    mov.l .L_load_colours_06030904, r2
    jsr @r2
    mov #0x10, r6
    mov.w .L_wpool_060308BE, r5
    mov.l .L_pool_06030930, r4
    mov.l .L_load_colours_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov #0x0, r10
    mov.w .L_wpool_060308C2, r2
    mov.w .L_wpool_060308C0, r9
    mov.l .L_option_cycles_06030934, r4
    mov r4, r13
    add r2, r4
    mov r4, r3
    mov.l r4, @(16, r15)
    cmp/hs r3, r13
    bf/s .L_06030850
    mov #0xF, r12
    bra .L_060309F0
    nop
.L_06030850:
    mov.l r10, @r15
    mov r10, r6
    mov.l .L_make_gradient_06030938, r2
    mov r13, r5
    mov.l .L_pool_06030930, r0
    mov.w @(r0, r10), r7
    mov.l .L_pool_0603092C, r3
    add r3, r6
    mov.w @r6, r6
    jsr @r2
    mov #0xA, r4
    mov.l .L_pool_06030928, r3
    mov.l @r15, r0
    mov.w @(r0, r3), r0
    extu.w r0, r0
    mov.l r0, @(4, r15)
    mov.l @(4, r15), r2
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r12, r0
    shll8 r0
    shll2 r0
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r12, r2
    shll2 r2
    shll2 r2
    shll r2
    or r2, r0
    mov r0, r2
    mov.l @(4, r15), r0
    shar r0
    and #0xF, r0
    or r2, r0
    bra .L_0603093C
    nop
.L_wpool_060308B2:
    .2byte 0x01E0
.L_wpool_060308B4:
    .2byte 0x02C0
.L_wpool_060308B6:
    .2byte 0x0100
.L_wpool_060308B8:
    .2byte 0x00C0
.L_wpool_060308BA:
    .2byte 0x0090
.L_wpool_060308BC:
    .2byte 0x00A0
.L_wpool_060308BE:
    .2byte 0x00B0
.L_wpool_060308C0:
    .2byte 0x0080
.L_wpool_060308C2:
    .2byte 0x0280
    .balign 4
.L_pool_060308C4:
    .4byte main_stop_sound
.L_pool_060308C8:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_060308CC:
    .4byte main_set_cd_volume
.L_pool_060308D0:
    .4byte main_pad_types
.L_pool_060308D4:
    .4byte main_set_pad_repeat
.L_clear_layers_060308D8:
    .4byte clear_layers
.L_set_window_060308DC:
    .4byte set_window
.L_pool_060308E0:
    .4byte VDP2_WPSY1
.L_pool_060308E4:
    .4byte VDP2_WPEY1
.L_pool_060308E8:
    .4byte VDP2_CCRNA
.L_pool_060308EC:
    .4byte CHARS_BACK
.L_pool_060308F0:
    .4byte MAP_NBG0_RIGHT
.L_pool_060308F4:
    .4byte MAP_NBG0
.L_pool_060308F8:
    .4byte OPT_BACK_MAP
.L_put_full_map_060308FC:
    .4byte put_full_map
.L_pool_06030900:
    .4byte OPT_BACK_COLOURS
.L_load_colours_06030904:
    .4byte load_colours
.L_pool_06030908:
    .4byte OPT_COLOURS_3
.L_pool_0603090C:
    .4byte OPT_BACK_SIZE
.L_pool_06030910:
    .4byte OPT
.L_copy_bytes_06030914:
    .4byte copy_bytes
.L_pool_06030918:
    .4byte OPT_ROWS_SIZE
.L_pool_0603091C:
    .4byte CHARS_OPTIONS
.L_pool_06030920:
    .4byte OPT_ROWS_CHARS
.L_pool_06030924:
    .4byte TITLED_LETTERS_COLOURS
.L_pool_06030928:
    .4byte OPT_COLOURS_0
.L_pool_0603092C:
    .4byte OPT_COLOURS_2
.L_pool_06030930:
    .4byte OPT_COLOURS_1
.L_option_cycles_06030934:
    .4byte option_cycles
.L_make_gradient_06030938:
    .4byte make_gradient
.L_0603093C:
    mov.w r0, @(12, r15)
    mov r0, r7
    mov.l .L_option_plain_colours_06030A6C, r2
    mov r0, r6
    mov.l @r15, r5
    add r2, r5
    mov.l r5, @(8, r15)
    mov.l .L_make_gradient_one_way_06030A70, r2
    jsr @r2
    mov #0x1, r4
    mov.l @(8, r15), r6
    mov #0x1, r5
    mov.l .L_set_cycled_colour_06030A74, r3
    mov #0x0, r7
    jsr @r3
    mov r9, r4
    mov.l .L_pool_06030A78, r0
    add #0x1, r9
    mov.l .L_pool_06030A7C, r3
    add #0x28, r13
    mov.l .L_make_gradient_06030A80, r2
    add #0x2, r10
    mov.l r10, @r15
    mov r10, r6
    mov.w @(r0, r10), r7
    mov r13, r5
    add r3, r6
    mov.w @r6, r6
    jsr @r2
    mov #0xA, r4
    mov.l .L_pool_06030A84, r3
    mov.l @r15, r0
    mov.w @(r0, r3), r0
    extu.w r0, r0
    mov.l r0, @(4, r15)
    shar r0
    mov.l @(4, r15), r2
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r12, r0
    shll8 r0
    shll2 r0
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r12, r2
    shll2 r2
    shll2 r2
    shll r2
    or r2, r0
    mov r0, r2
    mov.l @(4, r15), r0
    shar r0
    and #0xF, r0
    or r2, r0
    mov.w r0, @(8, r15)
    mov r0, r7
    mov.l .L_option_plain_colours_06030A6C, r2
    mov r0, r6
    mov.l @r15, r5
    add r2, r5
    mov.l r5, @(12, r15)
    mov.l .L_make_gradient_one_way_06030A70, r2
    jsr @r2
    mov #0x1, r4
    mov.l @(12, r15), r6
    mov #0x1, r5
    mov.l .L_set_cycled_colour_06030A74, r3
    mov #0x0, r7
    jsr @r3
    mov r9, r4
    mov.l @(16, r15), r2
    add #0x1, r9
    add #0x28, r13
    cmp/hs r2, r13
    bt/s .L_060309F0
    add #0x2, r10
    bra .L_06030850
    nop
.L_060309F0:
    mov.w .L_wpool_06030A66, r6
    mov.w .L_wpool_06030A68, r5
    mov.l .L_pool_06030A88, r4
    mov.l .L_load_colours_06030A8C, r2
    jsr @r2
    nop
    mov.l .L_pool_06030A90, r3
    mov.l .L_pool_06030A94, r5
    mov.l .L_pool_06030A98, r4
    mov.l .L_copy_bytes_06030A9C, r2
    jsr @r2
    mov.l @r3, r6
    /* == Ultimate: ultimate_settings == */
    mov.l .L_load_ultimate_chars_at, r2
    jsr @r2
    nop
    mov.l .L_menu_ticks_06030AA0, r2
    mov #0x0, r3
    mov.l .L_option_colours_06030AA4, r4
    mov.w r3, @r2
    mov.l .L_pool_06030AA8, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_pool_06030AAC, r3
    mov.l .L_start_fade_in_06030AB0, r1
    jsr @r1
    mov.w r2, @r3
    mov.l .L_pool_06030AB4, r2
    mov #0x0, r0
    mov.b r0, @r8
    mov #0xA, r3
    mov.b r3, @r14
    mov.b @r2, r3
    bsr light_option_rows
    mov.b r3, @r11
    mov.l .L_select_state_06030AB8, r1
    mov #0x3, r2
    mov.l .L_find_save_devices_06030ABC, r3
    mov.b r2, @r1
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06030A4C:
    mov.b @r8, r2
    add #0x1, r2
    mov.b r2, @r8
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x55, r0
    bt .L_06030A5E
    bra .L_06030CCE
    nop
.L_06030A5E:
    mov #0x5, r1
    mov.l .L_select_state_06030AB8, r2
    bra .L_06030CCE
    mov.b r1, @r2
.L_wpool_06030A66:
    .2byte 0x0100
.L_wpool_06030A68:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_option_plain_colours_06030A6C:
    .4byte option_plain_colours
.L_make_gradient_one_way_06030A70:
    .4byte make_gradient_one_way
.L_set_cycled_colour_06030A74:
    .4byte set_cycled_colour
.L_pool_06030A78:
    .4byte OPT_COLOURS_1
.L_pool_06030A7C:
    .4byte OPT_COLOURS_2
.L_make_gradient_06030A80:
    .4byte make_gradient
.L_pool_06030A84:
    .4byte OPT_COLOURS_0
.L_pool_06030A88:
    .4byte OPT_PADS_COLOURS
.L_load_colours_06030A8C:
    .4byte load_colours
.L_pool_06030A90:
    .4byte OPT_PADS_SIZE
.L_pool_06030A94:
    .4byte CHARS_PICTURE
.L_pool_06030A98:
    .4byte OPT_PADS_CHARS
.L_copy_bytes_06030A9C:
    .4byte copy_bytes
.L_menu_ticks_06030AA0:
    .4byte menu_ticks
.L_option_colours_06030AA4:
    .4byte option_colours
.L_pool_06030AA8:
    .4byte main_add_vblank_routine
.L_pool_06030AAC:
    .4byte VDP2_CCRNB
.L_start_fade_in_06030AB0:
    .4byte start_fade_in
.L_pool_06030AB4:
    .4byte SHARED_HANDLING_1
.L_select_state_06030AB8:
    .4byte select_state
.L_find_save_devices_06030ABC:
    .4byte find_save_devices
.L_load_ultimate_chars_at:
    .4byte load_ultimate_chars
.L_06030AC0:
    mov.l .L_option_values_06030BA8, r12
    mov.w .L_wpool_06030B9A, r2
    tst r4, r2
    bt .L_06030AE6
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r14, r3
    add #-0x1, r3
    mov.b r3, @r14
    mov #0xA, r3
    mov.b @r14, r2
    cmp/ge r3, r2
    bt .L_06030B06
    mov #0x16, r1  /* EXIT */
    mov.b r1, @r14
    bra .L_06030B06
    nop
.L_06030AE6:
    mov.w .L_wpool_06030B9C, r2
    tst r4, r2
    bt .L_06030B22
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r14, r3
    add #0x1, r3
    mov.b r3, @r14
    mov #0x16, r3
    mov.b @r14, r2
    cmp/gt r3, r2
    bf .L_06030B06
    mov #0xA, r1
    mov.b r1, @r14
.L_06030B06:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r12), r3
    mov.b r3, @r11
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra light_option_rows
    mov.l @r15+, r14
.L_06030B22:
    mov.w @(2, r5), r0
    mov.w .L_wpool_06030B9E, r2
    extu.w r0, r6
    tst r6, r2
    bf .L_06030B32
    mov.w .L_wpool_06030BA0, r1
    tst r6, r1
    bt .L_06030B62
.L_06030B32:
    mov #0x13, r1
    mov.l .L_option_cursor_06030BAC, r2
    mov.b @r2, r3
    cmp/ge r1, r3
    bf .L_06030B62
    mov.b @r14, r0
    cmp/eq #0x16, r0
    bf .L_06030B4A
    mov #0x0, r6
    mov #0x1, r5
    bra .L_06030B50
    mov r6, r4
.L_06030B4A:
    mov #0x3, r6
    mov #0x1, r5
    mov #0x0, r4
.L_06030B50:
    jsr @r13
    nop
    mov.b @r14, r3
    mov #0x0, r1
    mov.l .L_options_page_step_06030BB4, r0
    mov.l .L_select_state_06030BB0, r2
    mov.b r3, @r2
    bra .L_06030CCE
    mov.b r1, @r0
.L_06030B62:
    mov.w @(2, r5), r0
    mov.w .L_wpool_06030BA2, r3
    extu.w r0, r6
    tst r6, r3
    bf .L_06030B72
    mov.w .L_wpool_06030BA4, r2
    tst r6, r2
    bt .L_06030BBC
.L_06030B72:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov #0x0, r3
    mov.l .L_select_state_06030BB0, r1
    mov #0x6, r2
    mov.b r3, @r8
    mov.b r2, @r1
    mov.l .L_start_fade_out_06030BB8, r3
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06030B9A:
    .2byte 0x1000
.L_wpool_06030B9C:
    .2byte 0x2000
.L_wpool_06030B9E:
    .2byte 0x0400
.L_wpool_06030BA0:
    .2byte 0x0200
.L_wpool_06030BA2:
    .2byte 0x0100
.L_wpool_06030BA4:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_option_values_06030BA8:
    .4byte option_values
.L_option_cursor_06030BAC:
    .4byte option_cursor
.L_select_state_06030BB0:
    .4byte select_state
.L_options_page_step_06030BB4:
    .4byte options_page_step
.L_start_fade_out_06030BB8:
    .4byte start_fade_out
.L_06030BBC:
    mov.w .L_wpool_06030CE2, r3
    tst r4, r3
    bt/s .L_06030BFE
    mov #0x13, r5
    mov.b @r14, r2
    cmp/ge r5, r2
    bf .L_06030BCE
    bra .L_06030CCE
    nop
.L_06030BCE:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r11, r2
    add #-0x1, r2
    mov.b r2, @r11
    mov.b @r11, r3
    cmp/pz r3
    bt .L_06030BEC
    mov.b @r14, r3
    mov.l .L_option_ends_06030CE4, r0
    add #-0xA, r3
    mov.b @(r0, r3), r2
    mov.b r2, @r11
.L_06030BEC:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @r11, r3
    bsr light_option_rows
    mov.b r3, @(r0, r12)
    jsr @r10
    nop
    bra .L_06030CCE
    nop
.L_06030BFE:
    mov.l .L_pool_06030CE8, r2
    tst r2, r4
    bt .L_06030CCE
    mov.b @r14, r3
    cmp/ge r5, r3
    bt .L_06030CCE
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r11, r3
    mov.l .L_option_ends_06030CE4, r0
    add #0x1, r3
    mov.b r3, @r11
    mov.b @r11, r2
    mov.b @r14, r3
    add #-0xA, r3
    mov.b @(r0, r3), r1
    extu.b r1, r1
    cmp/gt r1, r2
    bf .L_06030C2C
    mov #0x0, r2
    mov.b r2, @r11
.L_06030C2C:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @r11, r3
    bsr light_option_rows
    mov.b r3, @(r0, r12)
    jsr @r10
    nop
    bra .L_06030CCE
    nop
.L_06030C3E:
    mov.b @r8, r2
    add #0x1, r2
    mov.b r2, @r8
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x55, r0
    bf .L_06030CCE
    mov.l .L_select_state_06030CEC, r2
    mov #0x17, r1
    mov.b r1, @r2
    mov.l .L_rows_to_settings_06030CF0, r1
    jsr @r1
    nop
    mov.l .L_options_were_left_06030CF4, r0
    mov #0x1, r3
    bra .L_06030CCE
    mov.l r3, @r0
.L_06030C60:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra sound_page
    mov.l @r15+, r14
.L_06030C74:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra controller_page
    mov.l @r15+, r14
.L_ultimate_page:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l .L_ultimate_page_at, r1
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_06030C88:
    mov.l .L_select_state_06030CEC, r0
    mov #0x0, r1
    mov.b r1, @r8
    mov #0x6, r2
    mov.l .L_start_fade_out_06030CF8, r1
    mov.b r2, @r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_06030CA8:
    mov.l .L_write_save_06030CFC, r1
    jsr @r1
    nop
    mov #0x3, r3
    mov.l .L_menu_state_06030D00, r1
    mov.b r3, @r1
    mov.l .L_option_colours_06030D04, r4
    mov.l .L_pool_06030D08, r3
    jsr @r3
    nop
    mov.l .L_pool_06030D0C, r2
    mov #0x1, r6
    mov #0x0, r5
    jsr @r2
    mov r5, r4
    mov #0x0, r6
    mov r6, r5
    jsr @r13
    mov r6, r4
.L_06030CCE:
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
.L_wpool_06030CE2:
    .2byte 0x4000
    .balign 4
.L_option_ends_06030CE4:
    .4byte option_ends
.L_pool_06030CE8:
    .4byte 0x00008000
.L_select_state_06030CEC:
    .4byte select_state
.L_rows_to_settings_06030CF0:
    .4byte rows_to_settings
.L_options_were_left_06030CF4:
    .4byte options_were_left
.L_start_fade_out_06030CF8:
    .4byte start_fade_out
.L_write_save_06030CFC:
    .4byte write_save
.L_menu_state_06030D00:
    .4byte menu_state
.L_option_colours_06030D04:
    .4byte option_colours
.L_pool_06030D08:
    .4byte main_remove_vblank_routine
.L_pool_06030D0C:
    .4byte main_stop_sound
.L_ultimate_page_at:
    .4byte ultimate_page
