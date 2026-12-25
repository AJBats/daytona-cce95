/* link_wait: CCE's 0602D520-0602D913
 * The waiting screen of a link: opens the link, counts down from 30 seconds (708h ticks), and goes
 * on when link_open says the other console is there, back to the menu when the time is up or B is
 * pressed. */
    .global link_wait
link_wait:
    mov.l r14, @-r15
    mov #0x55, r4
    mov.l .L_link_colour_ticks_0602D594, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
    mov.l .L_pool_0602D598, r8
    mov.l .L_pool_0602D59C, r9
    mov.l .L_link_wait_step_0602D5A0, r11
    mov.l .L_link_flash_ticks_0602D5A4, r12
    mov.l .L_link_wait_ticks_0602D5A8, r13
    mov.l .L_select_countdown_0602D5AC, r14
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_0602D5B0
    mov #0x0, r10
    cmp/eq #0x1, r0
    bf .L_0602D556
    bra .L_0602D68C
    nop
.L_0602D556:
    cmp/eq #0x2, r0
    bf .L_0602D55E
    bra .L_0602D73C
    nop
.L_0602D55E:
    cmp/eq #0x3, r0
    bf .L_0602D566
    bra .L_0602D80A
    nop
.L_0602D566:
    cmp/eq #0x4, r0
    bf .L_0602D56E
    bra .L_0602D8A2
    nop
.L_0602D56E:
    cmp/eq #0x5, r0
    bf .L_0602D576
    bra .L_0602D8C2
    nop
.L_0602D576:
    cmp/eq #0x6, r0
    bf .L_0602D57E
    bra .L_0602D8E2
    nop
.L_0602D57E:
    bra .L_0602D902
    nop
    .2byte 0xFFFF
    .balign 4
.L_countdown_ticks_0602D584:
    .4byte countdown_ticks
.L_pool_0602D588:
    .4byte MAP_NBG2
.L_clear_box_0602D58C:
    .4byte clear_box
.L_draw_countdown_number_0602D590:
    .4byte draw_countdown_number
.L_link_colour_ticks_0602D594:
    .4byte link_colour_ticks
.L_pool_0602D598:
    .4byte main_add_vblank_routine
.L_pool_0602D59C:
    .4byte main_remove_vblank_routine
.L_link_wait_step_0602D5A0:
    .4byte link_wait_step
.L_link_flash_ticks_0602D5A4:
    .4byte link_flash_ticks
.L_link_wait_ticks_0602D5A8:
    .4byte link_wait_ticks
.L_select_countdown_0602D5AC:
    .4byte select_countdown
.L_0602D5B0:
    mov.l .L_link_reset_0602D6B4, r3
    jsr @r3
    nop
    mov.l .L_link_start_0602D6B8, r2
    jsr @r2
    nop
    mov.l .L_clear_layers_0602D6BC, r3
    jsr @r3
    nop
    mov #0xD, r2
    mov.l .L_pool_0602D6C0, r3
    mov.w r2, @r3
    mov.l .L_copy_bytes_0602D6C4, r14
    mov.l .L_pool_0602D6C8, r2
    mov.l .L_pool_0602D6CC, r5
    mov.l .L_pool_0602D6D0, r4
    jsr @r14
    mov.l @r2, r6
    mov.w .L_wpool_0602D6AE, r3
    mov.l .L_pool_0602D6CC, r7
    mov.l .L_pool_0602D6D4, r6
    mov.l .L_pool_0602D6D8, r5
    mov.l .L_pool_0602D6DC, r4
    mov.l .L_put_full_map_0602D6E0, r2
    jsr @r2
    mov.l r3, @-r15
    mov.l .L_load_colours_0602D6E4, r9
    mov.w .L_wpool_0602D6AE, r6
    mov.l .L_pool_0602D6E8, r4
    jsr @r9
    mov r6, r5
    mov.l .L_pool_0602D6EC, r3
    mov.l .L_pool_0602D6F0, r5
    mov.l .L_pool_0602D6F4, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_pool_0602D6F8, r4
    mov #0x10, r6
    jsr @r9
    mov #0x0, r5
    mov.l .L_pool_0602D6FC, r4
    mov #0x10, r6
    jsr @r9
    mov r6, r5
    mov.l .L_pool_0602D6F0, r3
    mov #0x8, r1
    mov.l .L_pool_0602D700, r5
    mov #0x0, r2
    mov.l .L_pool_0602D704, r4
    mov #0x20, r7
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x18, r3
    mov.l .L_draw_picture_0602D708, r2
    mov.l r3, @-r15
    jsr @r2
    mov #0x26, r6
    mov.l .L_pool_0602D6F0, r2
    mov #0x9, r1
    mov.l .L_pool_0602D700, r5
    mov #0x10, r3
    mov.l .L_pool_0602D70C, r4
    mov #0x1A, r7
    mov.l r3, @-r15
    mov #0x19, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602D708, r2
    jsr @r2
    mov #0x3E, r6
    mov.l .L_pool_0602D710, r3
    add #0x24, r15
    mov.l .L_pool_0602D714, r5
    mov.l .L_pool_0602D718, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_pool_0602D71C, r2
    mov.l .L_pool_0602D720, r5
    mov.l .L_pool_0602D724, r4
    jsr @r14
    mov.l @r2, r6
    mov #0x10, r6
    mov.l .L_pool_0602D728, r4
    jsr @r9
    mov #0x20, r5
    mov #0x10, r6
    mov.l .L_pool_0602D72C, r4
    jsr @r9
    mov #0x30, r5
    bsr make_link_wait_cycles
    nop
    bsr make_link_wait_colours
    nop
    mov.l .L_start_fade_in_0602D730, r3
    jsr @r3
    nop
    mov.l .L_link_wait_glow_0602D734, r4
    jsr @r8
    nop
    mov #0x0, r2
    mov.l .L_link_colour_ticks_0602D738, r1
    mov r2, r3
    mov.l r2, @r12
    mov #0x1, r3
    mov.l r2, @r1
    mov.b r10, @r13
    bra .L_0602D902
    mov.b r3, @r11
.L_0602D68C:
    mov.b @r13, r1
    add #0x1, r1
    mov.b r1, @r13
    mov.l @r12, r3
    add #0x1, r3
    mov.l r3, @r12
    mov.b @r13, r2
    extu.b r2, r2
    cmp/gt r4, r2
    bt .L_0602D6A4
    bra .L_0602D902
    nop
.L_0602D6A4:
    mov.w .L_wpool_0602D6B0, r2
    mov #0x2, r3
    mov.l r2, @r14
    bra .L_0602D902
    mov.b r3, @r11
.L_wpool_0602D6AE:
    .2byte 0x0100
.L_wpool_0602D6B0:
    .2byte 0x0708
    .2byte 0xFFFF
    .balign 4
.L_link_reset_0602D6B4:
    .4byte link_reset
.L_link_start_0602D6B8:
    .4byte link_start
.L_clear_layers_0602D6BC:
    .4byte clear_layers
.L_pool_0602D6C0:
    .4byte VDP2_BGON
.L_copy_bytes_0602D6C4:
    .4byte copy_bytes
.L_pool_0602D6C8:
    .4byte LINK_WAIT_SIZE
.L_pool_0602D6CC:
    .4byte CHARS_BACK
.L_pool_0602D6D0:
    .4byte LINKED_MORE_CHARS
.L_pool_0602D6D4:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602D6D8:
    .4byte MAP_NBG0
.L_pool_0602D6DC:
    .4byte LINK_WAIT_MAP
.L_put_full_map_0602D6E0:
    .4byte put_full_map
.L_load_colours_0602D6E4:
    .4byte load_colours
.L_pool_0602D6E8:
    .4byte LINK_WAIT_COLOURS
.L_pool_0602D6EC:
    .4byte LINK_CABLE_SIZE
.L_pool_0602D6F0:
    .4byte CHARS_TEXT
.L_pool_0602D6F4:
    .4byte LINK_CABLE_CHARS
.L_pool_0602D6F8:
    .4byte LINK_CABLE_COLOURS_1
.L_pool_0602D6FC:
    .4byte LINK_CABLE_COLOURS_2
.L_pool_0602D700:
    .4byte MAP_NBG2
.L_pool_0602D704:
    .4byte LINK_CABLE_1_MAP
.L_draw_picture_0602D708:
    .4byte draw_picture
.L_pool_0602D70C:
    .4byte LINK_CABLE_2_MAP
.L_pool_0602D710:
    .4byte LINK_DIGITS_SIZE
.L_pool_0602D714:
    .4byte CHARS_LINK_DIGITS
.L_pool_0602D718:
    .4byte LINK_DIGITS_CHARS
.L_pool_0602D71C:
    .4byte LINK_PLAYERS_SIZE
.L_pool_0602D720:
    .4byte CHARS_TEXT + 0x1000
.L_pool_0602D724:
    .4byte LINK_PLAYERS_CHARS
.L_pool_0602D728:
    .4byte LINK_DIGITS_COLOURS
.L_pool_0602D72C:
    .4byte LINK_PLAYERS_COLOURS
.L_start_fade_in_0602D730:
    .4byte start_fade_in
.L_link_wait_glow_0602D734:
    .4byte link_wait_glow
.L_link_colour_ticks_0602D738:
    .4byte link_colour_ticks
.L_0602D73C:
    mov.l .L_link_open_0602D830, r1
    jsr @r1
    nop
    exts.b r0, r0
    tst r0, r0
    bf .L_0602D7AE
    bsr clear_link_countdown
    nop
    mov.l .L_link_player_0602D834, r2
    jsr @r2
    nop
    mov.l .L_pool_0602D838, r3
    mov.b r0, @r3
    exts.b r0, r0
    tst r0, r0
    bf .L_0602D776
    mov.l .L_pool_0602D83C, r1
    mov #0x3, r3
    mov.l .L_pool_0602D840, r5
    mov #0x30, r2
    mov.l .L_pool_0602D844, r4
    mov #0x18, r7
    mov.l r2, @-r15
    mov #0xE, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    bra .L_0602D78E
    mov #0x37, r6
.L_0602D776:
    mov #0x30, r1
    mov.l .L_pool_0602D83C, r2
    mov #0x3, r3
    mov.l .L_pool_0602D840, r5
    mov #0x18, r7
    mov.l .L_pool_0602D848, r4
    mov #0x37, r6
    mov.l r1, @-r15
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0xE, r2
    mov.l r2, @-r15
.L_0602D78E:
    mov.l .L_draw_picture_0602D84C, r3
    jsr @r3
    nop
    mov.l .L_link_wait_flash_0602D850, r4
    jsr @r8
    add #0x10, r15
    mov.l .L_link_wait_colours_0602D854, r4
    jsr @r8
    nop
    mov.l .L_link_checks_on_0602D858, r3
    mov #0x1, r2
    mov.b r2, @r3
    mov #0x3, r2
    mov.l r10, @r14
    bra .L_0602D7F4
    mov.b r2, @r11
.L_0602D7AE:
    mov.l @r14, r1
    mov.l .L_pool_0602D85C, r3
    add #0x3B, r1
    jsr @r3
    mov #0x3C, r0
    bsr draw_link_countdown
    mov r0, r4
    mov.l @r14, r0
    tst r0, r0
    bf .L_0602D7D6
    mov #0x0, r6
    mov.l .L_pool_0602D860, r3
    mov #0x1, r5
    jsr @r3
    mov r6, r4
    mov #0x4, r2
    mov #0x0, r3
    mov.b r2, @r11
    bra .L_0602D7F4
    mov.l r3, @r14
.L_0602D7D6:
    mov.l .L_pool_0602D864, r1
    mov.w .L_wpool_0602D82C, r3
    mov.w @(2, r1), r0
    extu.w r0, r0
    tst r3, r0
    bt .L_0602D7F4
    mov #0x0, r6
    mov.l .L_pool_0602D860, r2
    mov #0x1, r5
    jsr @r2
    mov r6, r4
    mov #0x4, r3
    mov #0x0, r2
    mov.b r3, @r11
    mov.l r2, @r14
.L_0602D7F4:
    mov.l @r12, r3
    add #0x1, r3
    mov.l r3, @r12
    mov.l @r14, r2
    add #-0x1, r2
    mov r2, r3
    mov.l r2, @r14
    cmp/pz r3
    bt .L_0602D902
    bra .L_0602D902
    mov.l r10, @r14
.L_0602D80A:
    mov.l @r12, r1
    add #0x1, r1
    mov.l r1, @r12
    mov.l @r14, r0
    cmp/eq #0x27, r0
    bf .L_0602D870
    mov.l .L_link_wait_glow_0602D868, r4
    jsr @r9
    nop
    mov.l .L_link_wait_flash_0602D850, r4
    jsr @r9
    nop
    mov.l .L_link_found_flash_0602D86C, r4
    jsr @r8
    nop
    bra .L_0602D89A
    nop
.L_wpool_0602D82C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_link_open_0602D830:
    .4byte link_open
.L_link_player_0602D834:
    .4byte link_player
.L_pool_0602D838:
    .4byte SHARED_MENU_PLAYER
.L_pool_0602D83C:
    .4byte CHARS_TEXT + 0x1000
.L_pool_0602D840:
    .4byte MAP_NBG2
.L_pool_0602D844:
    .4byte LINK_PLAYER_1_MAP
.L_pool_0602D848:
    .4byte LINK_PLAYER_2_MAP
.L_draw_picture_0602D84C:
    .4byte draw_picture
.L_link_wait_flash_0602D850:
    .4byte link_wait_flash
.L_link_wait_colours_0602D854:
    .4byte link_wait_colours
.L_link_checks_on_0602D858:
    .4byte link_checks_on
.L_pool_0602D85C:
    .4byte main_divide_long
.L_pool_0602D860:
    .4byte main_play_sound
.L_pool_0602D864:
    .4byte main_pads
.L_link_wait_glow_0602D868:
    .4byte link_wait_glow
.L_link_found_flash_0602D86C:
    .4byte link_found_flash
.L_0602D870:
    mov.l @r14, r0
    cmp/eq #0x4A, r0
    bf .L_0602D886
    mov.l .L_link_found_flash_0602D974, r4
    jsr @r9
    nop
    mov.l .L_link_wait_colours_0602D978, r4
    jsr @r9
    nop
    bra .L_0602D89A
    nop
.L_0602D886:
    mov.w .L_wpool_0602D970, r3
    mov.l @r14, r2
    cmp/eq r3, r2
    bf .L_0602D89A
    mov.l .L_start_fade_out_0602D97C, r2
    jsr @r2
    nop
    mov.b r10, @r13
    mov #0x5, r3
    mov.b r3, @r11
.L_0602D89A:
    mov.l @r14, r2
    add #0x1, r2
    bra .L_0602D902
    mov.l r2, @r14
.L_0602D8A2:
    mov.l .L_start_fade_out_0602D97C, r1
    jsr @r1
    nop
    mov.b r10, @r13
    mov #0x6, r3
    mov.l .L_link_close_0602D980, r2
    mov.b r3, @r11
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602D8C2:
    mov.l @r12, r0
    add #0x1, r0
    mov.l r0, @r12
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
    mov.b @r13, r2
    extu.b r2, r2
    cmp/gt r4, r2
    bf .L_0602D902
    mov #0x1F, r3
    mov.l .L_select_state_0602D988, r1
    mov.l .L_pool_0602D984, r2
    mov.b r10, @r2
    bra .L_0602D902
    mov.b r3, @r1
.L_0602D8E2:
    mov.b @r13, r0
    add #0x1, r0
    mov.b r0, @r13
    mov.b @r13, r3
    extu.b r3, r3
    cmp/gt r4, r3
    bf .L_0602D902
    mov.l .L_link_wait_glow_0602D98C, r4
    jsr @r9
    nop
    mov.l .L_link_wait_colours_0602D978, r4
    jsr @r9
    nop
    mov.l .L_menu_state_0602D990, r2
    mov #0x3, r3
    mov.b r3, @r2
.L_0602D902:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
