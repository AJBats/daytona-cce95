/* select_step: CCE's 0602B6A0-0602BFB3
 * The select screens by select_state: course, car, race type or handicap, transmission of the
 * choices in a link, countdown and the load of the race. Runs link_step first and leaves for
 * link_error when the link breaks. */

/* Ultimate, start_latch:
 * Start confirms one select step per press, as A and C do.
 *
 * CCE's select screens keep a Start latch, byte 06041898: the select loop
 * (0602B6A0, every frame, before the screen in hand) set it whenever Start
 * was pushed, and each step reads it as confirm, alongside A or C pushed.
 * Nothing cleared it, so one Start at course select confirmed the course,
 * the course's second step (0602E294), the car (0602EF2C) and the gearbox
 * (0602F060): the race began on the Hornet, AT (a playtester's report).
 *
 * The loop now writes the latch every frame: 1 while Start is pushed (and
 * 0601336C is 0, as before), else 0. So it reads like A or C pushed.
 */

    .global select_step
select_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_link_step_0602B718, r3
    jsr @r3
    nop
    /* == Ultimate: start_latch == */
    mov.l .L_pool_0602B71C, r2
    mov.w .L_wpool_0602B714, r3
    mov.w @(2, r2), r0
    mov.l .L_pool_0602B720, r1
    mov.b @r1, r1
    tst r3, r0
    movt r0
    or r1, r0
    tst r0, r0
    movt r0
    mov.l .L_start_pressed_0602B724, r2
    mov.b r0, @r2
    mov #0x1, r9
    mov.l .L_select_state_0602B728, r11
    mov.l .L_pool_0602B72C, r3
    mov.b @r3, r0
    cmp/eq #0x3, r0
    bt/s .L_0602B6E2
    mov r0, r4
    mov r4, r0
    cmp/eq #0x4, r0
    bf .L_0602B6EE
.L_0602B6E2:
    mov.l .L_pool_0602B730, r2
    mov.w @r2, r3
    tst r3, r3
    bt .L_0602B6EE
    mov #0x1E, r1
    mov.b r1, @r11
.L_0602B6EE:
    mov #0x11, r4
    mov.l .L_fill_map_char_0602B738, r12
    mov #0x0, r13
    mov.l .L_load_colours_0602B744, r14
    mov.l .L_menu_state_0602B734, r5
    mov.l .L_select_substep_0602B73C, r8
    mov.l .L_copy_bytes_0602B740, r10
    mov.b @r11, r0
    mov #0x20, r1
    cmp/hs r1, r0
    bf .L_0602B708
    bra .L_0602BFA2
    nop
.L_0602B708:
    shll r0
    mov r0, r1
    mova DAT_0602B748, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0602B714:
.L_wpool_0602B714:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_link_step_0602B718:
    .4byte link_step
.L_pool_0602B71C:
    .4byte main_pads
.L_pool_0602B720:
    .4byte main_xband_on
.L_start_pressed_0602B724:
    .4byte start_pressed
.L_select_state_0602B728:
    .4byte select_state
.L_pool_0602B72C:
    .4byte SHARED_MODE
.L_pool_0602B730:
    .4byte main_link_error
.L_menu_state_0602B734:
    .4byte menu_state
.L_fill_map_char_0602B738:
    .4byte fill_map_char
.L_select_substep_0602B73C:
    .4byte select_substep
.L_copy_bytes_0602B740:
    .4byte copy_bytes
.L_load_colours_0602B744:
    .4byte load_colours
    .balign 4
DAT_0602B748:
    .2byte .L_0602B788 - .L_base_0602B714
    .2byte .L_0602B822 - .L_base_0602B714
    .2byte .L_0602B8B8 - .L_base_0602B714
    .2byte .L_0602BCFC - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BF8A - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BFA2 - .L_base_0602B714
    .2byte .L_0602BD16 - .L_base_0602B714
    .2byte .L_0602BD22 - .L_base_0602B714
    .2byte .L_0602BD9C - .L_base_0602B714
    .2byte .L_0602BE1A - .L_base_0602B714
    .2byte .L_0602BE2E - .L_base_0602B714
    .2byte .L_0602BE7C - .L_base_0602B714
    .2byte .L_0602BE9A - .L_base_0602B714
    .2byte .L_0602BEA6 - .L_base_0602B714
    .2byte .L_0602BF10 - .L_base_0602B714
    .2byte .L_0602BF56 - .L_base_0602B714
    .2byte .L_0602BE8E - .L_base_0602B714
    .2byte .L_0602BEA6 - .L_base_0602B714
    .2byte .L_0602BF68 - .L_base_0602B714
    .2byte .L_0602BF76 - .L_base_0602B714
    .2byte .L_0602BF8E - .L_base_0602B714
    .2byte .L_0602B836 - .L_base_0602B714
.L_0602B788:
    mov.l .L_link_error_step_0602B858, r3
    mov.b r13, @r3
    mov.l .L_pool_0602B85C, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602B79E
    mov #0x4, r0
    mov.l .L_pool_0602B860, r1
    bra .L_0602B7A6
    mov.b r0, @r1
.L_0602B79E:
    mov.b @r5, r1
    mov.l .L_pool_0602B860, r0
    add #-0xA, r1
    mov.b r1, @r0
.L_0602B7A6:
    mov.l .L_pool_0602B864, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0602B7BA
    mov.l .L_pool_0602B868, r1
    mov.l .L_pool_0602B86C, r3
    mov.b r13, @r1
    mov.b r9, @r3
    mov.l .L_pool_0602B870, r2
    mov.b r13, @r2
.L_0602B7BA:
    mov #0xF, r2
    mov.l .L_pool_0602B878, r1
    mov.l .L_link_wait_step_0602B874, r3
    mov.l .L_pool_0602B87C, r0
    mov.b r13, @r3
    mov.w r2, @r1
    mov.l .L_pool_0602B880, r2
    mov.l .L_pool_0602B884, r3
    mov.w r0, @r2
    mov.w .L_wpool_0602B856, r6
    mov.l .L_pool_0602B888, r5
    mov.l .L_pool_0602B88C, r4
    jsr @r12
    mov.w r13, @r3
    mov.w .L_wpool_0602B856, r6
    mov.l .L_pool_0602B888, r5
    mov.l .L_pool_0602B890, r4
    jsr @r12
    nop
    mov.l .L_link_wait_ticks_0602B894, r2
    mov.b r13, @r2
    mov.l .L_pool_0602B860, r3
    mov.b @r3, r0
    cmp/eq #0x3, r0
    bf .L_0602B81C
    mov.l .L_pool_0602B898, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bf .L_0602B7FA
    mov #0x1F, r0
    bra .L_0602BFA2
    mov.b r0, @r11
.L_0602B7FA:
    mov r13, r0
    mov.l .L_pool_0602B868, r3
    mov.l .L_pool_0602B89C, r2
    mov.l .L_pool_0602B8A0, r4
    mov.b r13, @r2
    mov.b r0, @(1, r4)
    mov.b r0, @r4
    mov.l .L_pool_0602B8A4, r4
    mov.b r0, @(1, r4)
    mov.b r0, @r4
    mov.b r0, @r3
    mov.l .L_pool_0602B86C, r1
    mov.b r9, @r1
    mov.l .L_pool_0602B870, r2
    mov.b r0, @r2
    bra .L_0602BFA2
    mov.b r9, @r11
.L_0602B81C:
    mov #0x2, r1
    bra .L_0602BFA2
    mov.b r1, @r11
.L_0602B822:
    lds.l @r15+, pr
    mov.l .L_link_wait_0602B8A8, r2
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602B836:
    mov.l .L_link_agree_0602B8AC, r2
    jsr @r2
    mov #0x3, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_0602B846
    bra .L_0602BFA2
    nop
.L_0602B846:
    mov.l .L_link_player_0602B8B0, r3
    jsr @r3
    nop
    mov.l .L_pool_0602B8B4, r2
    mov #0x2, r3
    mov.b r0, @r2
    bra .L_0602BFA2
    mov.b r3, @r11
.L_wpool_0602B856:
    .2byte 0x0200
    .balign 4
.L_link_error_step_0602B858:
    .4byte link_error_step
.L_pool_0602B85C:
    .4byte main_xband_on
.L_pool_0602B860:
    .4byte SHARED_MODE
.L_pool_0602B864:
    .4byte SHARED_CHOSEN
.L_pool_0602B868:
    .4byte SHARED_CATCH_UP
.L_pool_0602B86C:
    .4byte SHARED_LEAD_SECONDS
.L_pool_0602B870:
    .4byte SHARED_HANDICAP
.L_link_wait_step_0602B874:
    .4byte link_wait_step
.L_pool_0602B878:
    .4byte VDP2_BGON
.L_pool_0602B87C:
    .4byte 0x0000C002
.L_pool_0602B880:
    .4byte VDP2_PNCN3
.L_pool_0602B884:
    .4byte VDP2_CCRNB
.L_pool_0602B888:
    .4byte CHARS_PICTURE
.L_pool_0602B88C:
    .4byte MAP_NBG1
.L_pool_0602B890:
    .4byte MAP_NBG1_RIGHT
.L_link_wait_ticks_0602B894:
    .4byte link_wait_ticks
.L_pool_0602B898:
    .4byte SHARED_CAME_FROM
.L_pool_0602B89C:
    .4byte SHARED_COURSE
.L_pool_0602B8A0:
    .4byte SHARED_CAR_1
.L_pool_0602B8A4:
    .4byte SHARED_GEARBOX_1
.L_link_wait_0602B8A8:
    .4byte link_wait
.L_link_agree_0602B8AC:
    .4byte link_agree
.L_link_player_0602B8B0:
    .4byte link_player
.L_pool_0602B8B4:
    .4byte SHARED_MENU_PLAYER
.L_0602B8B8:
    mov.b @r5, r0
    cmp/eq #0xD, r0
    bf .L_0602B8C2
    mov.l .L_link_checks_on_0602B99C, r2
    mov.b r9, @r2
.L_0602B8C2:
    mov.l .L_pool_0602B9A0, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602B8D4
    mov #0x0, r6
    mov.l .L_pool_0602B9A4, r1
    mov r6, r5
    jsr @r1
    mov r6, r4
.L_0602B8D4:
    mov.l .L_link_error_step_0602B9A8, r3
    mov #0xF, r2
    mov.l .L_pool_0602B9AC, r1
    mov.b r13, @r3
    mov.w r2, @r1
    mov.l .L_clear_nbg2_0602B9B0, r2
    jsr @r2
    nop
    mov.l .L_clear_nbg3_0602B9B4, r3
    jsr @r3
    nop
    mov #0x20, r0
    mov.l .L_pool_0602B9B8, r3
    mov #0x10, r6
    mov.l .L_pool_0602B9BC, r4
    mov.w r0, @r3
    jsr @r14
    mov r6, r5
    mov.l .L_dimmed_colours_0602B9C0, r4
    mov #0x10, r6
    jsr @r14
    mov #0x20, r5
    mov.l .L_pool_0602B9C4, r4
    mov #0x10, r6
    jsr @r14
    mov #0x50, r5
    mov.l .L_pool_0602B9C8, r4
    mov #0x10, r6
    jsr @r14
    mov #0x60, r5
    mov.w .L_wpool_0602B98E, r12
    mov.w .L_wpool_0602B990, r5
    mov.l .L_pool_0602B9CC, r4
    jsr @r14
    mov r12, r6
    mov.l .L_pool_0602B9D0, r2
    mov.l .L_pool_0602B9D4, r5
    mov.l .L_pool_0602B9D8, r4
    jsr @r10
    mov.l @r2, r6
    mov.l .L_pool_0602B9DC, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_0602B94C
    cmp/eq #0x1, r0
    bt .L_0602BA0C
    cmp/eq #0x2, r0
    bf .L_0602B938
    bra .L_0602BC74
    nop
.L_0602B938:
    cmp/eq #0x3, r0
    bf .L_0602B940
    bra .L_0602BB8C
    nop
.L_0602B940:
    cmp/eq #0x4, r0
    bf .L_0602B948
    bra .L_0602BA60
    nop
.L_0602B948:
    bra .L_0602BCD2
    nop
.L_0602B94C:
    mov.l .L_pool_0602B9E0, r2
    mov.l .L_pool_0602B9E4, r5
    mov.l .L_pool_0602B9E8, r4
    jsr @r10
    mov.l @r2, r6
    mov.l .L_pool_0602B9E4, r7
    mov.l .L_pool_0602B9EC, r6
    mov.l .L_pool_0602B9F0, r5
    mov.l .L_pool_0602B9F4, r4
    mov.l .L_put_full_map_0602B9F8, r3
    jsr @r3
    mov.l r12, @-r15
    mov.l .L_pool_0602B9FC, r4
    add #0x4, r15
    mov r12, r6
    jsr @r14
    mov r12, r5
    mov.w .L_wpool_0602B992, r5
    mov.l .L_lit_colours_arcade_0602BA00, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602B994, r5
    mov.l .L_pool_0602BA04, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602B996, r5
    mov.l .L_pool_0602BA04, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602B998, r5
    mov.l .L_pool_0602BA08, r4
    bra .L_0602BCCE
    mov r12, r6
.L_wpool_0602B98E:
    .2byte 0x0100
.L_wpool_0602B990:
    .2byte 0x0200
.L_wpool_0602B992:
    .2byte 0x0090
.L_wpool_0602B994:
    .2byte 0x00A0
.L_wpool_0602B996:
    .2byte 0x00B0
.L_wpool_0602B998:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_link_checks_on_0602B99C:
    .4byte link_checks_on
.L_pool_0602B9A0:
    .4byte SHARED_CAME_FROM
.L_pool_0602B9A4:
    .4byte main_play_sound
.L_link_error_step_0602B9A8:
    .4byte link_error_step
.L_pool_0602B9AC:
    .4byte VDP2_BGON
.L_clear_nbg2_0602B9B0:
    .4byte clear_nbg2
.L_clear_nbg3_0602B9B4:
    .4byte clear_nbg3
.L_pool_0602B9B8:
    .4byte VDP2_CHCTLB
.L_pool_0602B9BC:
    .4byte SELECT_COLOURS_6
.L_dimmed_colours_0602B9C0:
    .4byte dimmed_colours
.L_pool_0602B9C4:
    .4byte SELECT_COLOURS_9
.L_pool_0602B9C8:
    .4byte SELECT_COLOURS_11
.L_pool_0602B9CC:
    .4byte SELECT_COURSES_COLOURS
.L_pool_0602B9D0:
    .4byte SELECT_BALANCE_SIZE
.L_pool_0602B9D4:
    .4byte CHARS_CAR_1
.L_pool_0602B9D8:
    .4byte SELECT_BALANCE_CHARS
.L_pool_0602B9DC:
    .4byte SHARED_MODE
.L_pool_0602B9E0:
    .4byte ARC_BACK_SIZE
.L_pool_0602B9E4:
    .4byte CHARS_BACK
.L_pool_0602B9E8:
    .4byte SELECT_BACK_CHARS
.L_pool_0602B9EC:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602B9F0:
    .4byte MAP_NBG0
.L_pool_0602B9F4:
    .4byte ARC_BACK_MAP
.L_put_full_map_0602B9F8:
    .4byte put_full_map
.L_pool_0602B9FC:
    .4byte ARC_BACK_COLOURS
.L_lit_colours_arcade_0602BA00:
    .4byte lit_colours_arcade
.L_pool_0602BA04:
    .4byte SELECT_COLOURS_1
.L_pool_0602BA08:
    .4byte SELECT_ARCADE_COLOURS
.L_0602BA0C:
    mov.l .L_pool_0602BAB0, r1
    mov.l .L_pool_0602BAB4, r5
    mov.l .L_pool_0602BAB8, r4
    jsr @r10
    mov.l @r1, r6
    mov.l .L_pool_0602BAB4, r7
    mov.l .L_pool_0602BABC, r6
    mov.l .L_pool_0602BAC0, r5
    mov.l .L_pool_0602BAC4, r4
    mov.l .L_put_full_map_0602BAC8, r3
    jsr @r3
    mov.l r12, @-r15
    mov.l .L_pool_0602BACC, r2
    add #0x4, r15
    mov.l .L_pool_0602BAD0, r5
    mov.l .L_pool_0602BAD4, r4
    jsr @r10
    mov.l @r2, r6
    mov.l .L_pool_0602BAD8, r4
    mov #0x10, r6
    jsr @r14
    mov #0x0, r5
    mov.l .L_pool_0602BADC, r4
    mov r12, r6
    jsr @r14
    mov r12, r5
    mov.w .L_wpool_0602BAA6, r5
    mov.l .L_lit_colours_attack_0602BAE0, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BAA8, r5
    mov.l .L_pool_0602BAE4, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BAAA, r5
    mov.l .L_pool_0602BAE4, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BAAC, r5
    mov.l .L_pool_0602BAE8, r4
    bra .L_0602BCCE
    mov r12, r6
.L_0602BA60:
    mov.l .L_pool_0602BAEC, r2
    mov.l .L_pool_0602BAB4, r5
    mov.l .L_pool_0602BAF0, r4
    jsr @r10
    mov.l @r2, r6
    mov.l .L_pool_0602BAB4, r7
    mov.l .L_pool_0602BABC, r6
    mov.l .L_pool_0602BAC0, r5
    mov.l .L_pool_0602BAF4, r4
    mov.l .L_put_full_map_0602BAC8, r3
    jsr @r3
    mov.l r12, @-r15
    mov.l .L_pool_0602BAF8, r4
    add #0x4, r15
    mov r12, r6
    jsr @r14
    mov r12, r5
    mov.l .L_pool_0602BAFC, r2
    mov.l .L_pool_0602BB00, r5
    mov.l .L_pool_0602BB04, r4
    jsr @r10
    mov.l @r2, r6
    mov.l .L_pool_0602BB08, r3
    mov.l .L_pool_0602BAD0, r5
    mov.l .L_pool_0602BB0C, r4
    jsr @r10
    mov.l @r3, r6
    mov.l .L_pool_0602BB10, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602BB18
    mov #0x10, r6
    mov.l .L_pool_0602BB14, r4
    bra .L_0602BB1E
    mov #0x70, r5
.L_wpool_0602BAA6:
    .2byte 0x0090
.L_wpool_0602BAA8:
    .2byte 0x00A0
.L_wpool_0602BAAA:
    .2byte 0x00B0
.L_wpool_0602BAAC:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_pool_0602BAB0:
    .4byte TA_BACK_SIZE
.L_pool_0602BAB4:
    .4byte CHARS_BACK
.L_pool_0602BAB8:
    .4byte SELECT_BACK_CHARS
.L_pool_0602BABC:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602BAC0:
    .4byte MAP_NBG0
.L_pool_0602BAC4:
    .4byte TA_BACK_MAP
.L_put_full_map_0602BAC8:
    .4byte put_full_map
.L_pool_0602BACC:
    .4byte SELECT_DIGITS_SIZE
.L_pool_0602BAD0:
    .4byte CHARS_DIGITS
.L_pool_0602BAD4:
    .4byte SELECT_DIGITS_CHARS
.L_pool_0602BAD8:
    .4byte SELECT_COLOURS_10
.L_pool_0602BADC:
    .4byte TA_BACK_COLOURS
.L_lit_colours_attack_0602BAE0:
    .4byte lit_colours_attack
.L_pool_0602BAE4:
    .4byte SELECT_COLOURS_0
.L_pool_0602BAE8:
    .4byte SELECT_TIME_ATTACK_COLOURS
.L_pool_0602BAEC:
    .4byte XBAND_BACK_SIZE
.L_pool_0602BAF0:
    .4byte XBAND_BACK_CHARS
.L_pool_0602BAF4:
    .4byte XBAND_BACK_MAP
.L_pool_0602BAF8:
    .4byte XBAND_BACK_COLOURS
.L_pool_0602BAFC:
    .4byte XBAND_HAND_SIZE
.L_pool_0602BB00:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602BB04:
    .4byte XBAND_HAND_CHARS
.L_pool_0602BB08:
    .4byte XBAND_COUNTDOWN_SIZE
.L_pool_0602BB0C:
    .4byte LINKED_MORE_CHARS
.L_pool_0602BB10:
    .4byte SHARED_MENU_PLAYER
.L_pool_0602BB14:
    .4byte XBAND_HAND_COLOURS
.L_0602BB18:
    mov.l .L_rival_colours_modem_player_2_0602BC10, r4
    mov #0x10, r6
    mov #0x70, r5
.L_0602BB1E:
    jsr @r14
    nop
    mov.w .L_wpool_0602BC00, r5
    mov.l .L_pool_0602BC14, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC02, r5
    mov.l .L_rival_colours_modem_0602BC18, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC04, r5
    mov.l .L_rival_colours_modem_0602BC18, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC06, r5
    mov.l .L_rival_colours_modem_lit_0602BC1C, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC08, r5
    mov.l .L_lit_colours_modem_0602BC20, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC0A, r5
    mov.l .L_pool_0602BC24, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC0C, r5
    mov.l .L_pool_0602BC24, r4
    jsr @r14
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602BC28, r4
    jsr @r14
    mov r6, r5
    mov #0x10, r6
    mov.l .L_dimmed_colours_0602BC2C, r4
    jsr @r14
    mov #0x20, r5
    mov #0x10, r6
    mov.l .L_pool_0602BC28, r4
    jsr @r14
    mov #0x30, r5
    mov #0x10, r6
    mov.l .L_dimmed_colours_0602BC2C, r4
    jsr @r14
    mov #0x40, r5
    mov.w .L_wpool_0602BC0E, r5
    mov.l .L_pool_0602BC30, r4
    jsr @r14
    mov r12, r6
    mov #0x10, r6
    mov.l .L_pool_0602BC34, r4
    mov r6, r5
    bra .L_0602BCCE
    add #0x70, r5
.L_0602BB8C:
    mov.l .L_pool_0602BC38, r1
    mov.l .L_pool_0602BC3C, r5
    mov.l .L_pool_0602BC40, r4
    jsr @r10
    mov.l @r1, r6
    mov.l .L_pool_0602BC3C, r7
    mov.l .L_pool_0602BC44, r6
    mov.l .L_pool_0602BC48, r5
    mov.l .L_pool_0602BC4C, r4
    mov.l .L_put_full_map_0602BC50, r3
    jsr @r3
    mov.l r12, @-r15
    mov.l .L_pool_0602BC54, r4
    add #0x4, r15
    mov r12, r6
    jsr @r14
    mov r12, r5
    mov.w .L_wpool_0602BC02, r5
    mov.l .L_rival_colours_link_0602BC58, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC04, r5
    mov.l .L_rival_colours_link_0602BC58, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC06, r5
    mov.l .L_rival_colours_link_lit_0602BC5C, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC08, r5
    mov.l .L_lit_colours_link_0602BC60, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC0A, r5
    mov.l .L_pool_0602BC64, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BC0C, r5
    mov.l .L_pool_0602BC64, r4
    jsr @r14
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602BC68, r4
    jsr @r14
    mov #0x30, r5
    mov #0x10, r6
    mov.l .L_dimmed_colours_0602BC2C, r4
    jsr @r14
    mov #0x40, r5
    mov.w .L_wpool_0602BC0E, r5
    mov.l .L_pool_0602BC6C, r4
    jsr @r14
    mov r12, r6
    mov #0x10, r6
    mov.l .L_pool_0602BC70, r4
    mov r6, r5
    bra .L_0602BCCE
    add #0x70, r5
.L_wpool_0602BC00:
    .2byte 0x00F0
.L_wpool_0602BC02:
    .2byte 0x00C0
.L_wpool_0602BC04:
    .2byte 0x00D0
.L_wpool_0602BC06:
    .2byte 0x00E0
.L_wpool_0602BC08:
    .2byte 0x0090
.L_wpool_0602BC0A:
    .2byte 0x00A0
.L_wpool_0602BC0C:
    .2byte 0x00B0
.L_wpool_0602BC0E:
    .2byte 0x0300
    .balign 4
.L_rival_colours_modem_player_2_0602BC10:
    .4byte rival_colours_modem_player_2
.L_pool_0602BC14:
    .4byte XBAND_COUNTDOWN_COLOURS
.L_rival_colours_modem_0602BC18:
    .4byte rival_colours_modem
.L_rival_colours_modem_lit_0602BC1C:
    .4byte rival_colours_modem_lit
.L_lit_colours_modem_0602BC20:
    .4byte lit_colours_modem
.L_pool_0602BC24:
    .4byte SELECT_COLOURS_4
.L_pool_0602BC28:
    .4byte SELECT_COLOURS_8
.L_dimmed_colours_0602BC2C:
    .4byte dimmed_colours
.L_pool_0602BC30:
    .4byte SELECT_MODEM_COLOURS
.L_pool_0602BC34:
    .4byte SELECT_COLOURS_7
.L_pool_0602BC38:
    .4byte LINK_BACK_SIZE
.L_pool_0602BC3C:
    .4byte CHARS_BACK
.L_pool_0602BC40:
    .4byte LINK_BACK_CHARS
.L_pool_0602BC44:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602BC48:
    .4byte MAP_NBG0
.L_pool_0602BC4C:
    .4byte LINK_BACK_MAP
.L_put_full_map_0602BC50:
    .4byte put_full_map
.L_pool_0602BC54:
    .4byte LINK_BACK_COLOURS
.L_rival_colours_link_0602BC58:
    .4byte rival_colours_link
.L_rival_colours_link_lit_0602BC5C:
    .4byte rival_colours_link_lit
.L_lit_colours_link_0602BC60:
    .4byte lit_colours_link
.L_pool_0602BC64:
    .4byte SELECT_COLOURS_3
.L_pool_0602BC68:
    .4byte SELECT_COLOURS_6
.L_pool_0602BC6C:
    .4byte SELECT_LINK_COLOURS
.L_pool_0602BC70:
    .4byte SELECT_COLOURS_5
.L_0602BC74:
    mov.l .L_pool_0602BD40, r1
    mov.l .L_pool_0602BD44, r5
    mov.l .L_pool_0602BD48, r4
    jsr @r10
    mov.l @r1, r6
    mov.l .L_pool_0602BD44, r7
    mov.l .L_pool_0602BD4C, r6
    mov.l .L_pool_0602BD50, r5
    mov.l .L_pool_0602BD54, r4
    mov.l .L_put_full_map_0602BD58, r3
    jsr @r3
    mov.l r12, @-r15
    mov.l .L_pool_0602BD5C, r4
    add #0x4, r15
    mov r12, r6
    jsr @r14
    mov r12, r5
    mov.w .L_wpool_0602BD36, r5
    mov.l .L_lit_colours_two_player_0602BD60, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BD38, r5
    mov.l .L_pool_0602BD64, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_0602BD3A, r5
    mov.l .L_pool_0602BD64, r4
    jsr @r14
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602BD68, r4
    jsr @r14
    mov #0x30, r5
    mov #0x10, r6
    mov.l .L_dimmed_colours_0602BD6C, r4
    jsr @r14
    mov #0x40, r5
    mov.w .L_wpool_0602BD3C, r5
    mov.l .L_pool_0602BD70, r4
    jsr @r14
    mov r12, r6
    mov #0x10, r6
    mov.l .L_pool_0602BD74, r4
    mov r6, r5
    add #0x70, r5
.L_0602BCCE:
    jsr @r14
    nop
.L_0602BCD2:
    mov.l .L_select_colours_0602BD78, r4
    mov.l .L_pool_0602BD7C, r3
    jsr @r3
    nop
    mov.l .L_rival_cycle_speed_0602BD80, r2
    mov.l .L_lit_cycle_speed_0602BD84, r3
    mov.l r9, @r2
    mov.l r9, @r3
    mov.l .L_rival_cycle_place_0602BD88, r1
    mov.l .L_lit_cycle_place_0602BD8C, r3
    mov.b r13, @r1
    mov.b r13, @r3
    mov.l .L_choose_course_0602BD90, r2
    jsr @r2
    mov.b r13, @r8
    mov.l .L_start_fade_in_0602BD94, r3
    jsr @r3
    nop
    mov #0x3, r2
    bra .L_0602BFA2
    mov.b r2, @r11
.L_0602BCFC:
    mov.l .L_link_wait_ticks_0602BD98, r1
    mov #0x55, r2
    mov.b @r1, r3
    add #0x1, r3
    mov.b r3, @r1
    extu.b r3, r3
    cmp/gt r2, r3
    bt .L_0602BD10
    bra .L_0602BFA2
    nop
.L_0602BD10:
    mov.b r4, @r11
    bra .L_0602BFA2
    mov.b r9, @r8
.L_0602BD16:
    mov.b r4, @r11
    mov.l .L_choose_course_0602BD90, r3
    jsr @r3
    mov.b r13, @r8
    bra .L_0602BFA2
    mov.b r9, @r8
.L_0602BD22:
    lds.l @r15+, pr
    mov.l .L_choose_course_0602BD90, r3
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_0602BD36:
    .2byte 0x0090
.L_wpool_0602BD38:
    .2byte 0x00A0
.L_wpool_0602BD3A:
    .2byte 0x00B0
.L_wpool_0602BD3C:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_pool_0602BD40:
    .4byte TWO_P_BACK_SIZE
.L_pool_0602BD44:
    .4byte CHARS_BACK
.L_pool_0602BD48:
    .4byte SELECT_BACK_CHARS
.L_pool_0602BD4C:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602BD50:
    .4byte MAP_NBG0
.L_pool_0602BD54:
    .4byte TWO_P_BACK_MAP
.L_put_full_map_0602BD58:
    .4byte put_full_map
.L_pool_0602BD5C:
    .4byte TWO_P_BACK_COLOURS
.L_lit_colours_two_player_0602BD60:
    .4byte lit_colours_two_player
.L_pool_0602BD64:
    .4byte SELECT_COLOURS_2
.L_pool_0602BD68:
    .4byte SELECT_COLOURS_6
.L_dimmed_colours_0602BD6C:
    .4byte dimmed_colours
.L_pool_0602BD70:
    .4byte SELECT_TWO_PLAYER_COLOURS
.L_pool_0602BD74:
    .4byte SELECT_COLOURS_5
.L_select_colours_0602BD78:
    .4byte select_colours
.L_pool_0602BD7C:
    .4byte main_add_vblank_routine
.L_rival_cycle_speed_0602BD80:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602BD84:
    .4byte lit_cycle_speed
.L_rival_cycle_place_0602BD88:
    .4byte rival_cycle_place
.L_lit_cycle_place_0602BD8C:
    .4byte lit_cycle_place
.L_choose_course_0602BD90:
    .4byte choose_course
.L_start_fade_in_0602BD94:
    .4byte start_fade_in
.L_link_wait_ticks_0602BD98:
    .4byte link_wait_ticks
.L_0602BD9C:
    mov.l .L_pool_0602BEB8, r2
    mov #0x3C, r7
    mov.l .L_clear_box_0602BEBC, r1
    mov #0x10, r3
    mov.l r3, @-r15
    mov #0x3F, r6
    mov.l r2, @-r15
    mov #0x0, r5
    jsr @r1
    mov #0x2E, r4
    mov.l .L_pool_0602BEC0, r2
    mov #0x3C, r7
    mov.l .L_clear_box_0602BEBC, r1
    mov #0x10, r3
    mov.l r3, @-r15
    mov #0x3F, r6
    mov.l r2, @-r15
    mov #0xC, r5
    jsr @r1
    mov #0x0, r4
    /* == Ultimate: course_song == */
    mov.l .L_clear_course_song, r3
    jsr @r3
    add #0x10, r15
    mov.l .L_pool_0602BEC4, r3
    mov.l .L_pool_0602BEC8, r5
    mov.l .L_pool_0602BECC, r4
    jsr @r10
    mov.l @r3, r6
    mov.l .L_pool_0602BED0, r2
    mov.l .L_pool_0602BED4, r4
    mov.l .L_pool_0602BED8, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf/s .L_0602BDF2
    mov.l @r2, r6
    mov.l .L_pool_0602BEDC, r5
    jsr @r10
    nop
    mov.l .L_pool_0602BEE0, r4
    mov #0x10, r6
    mov r6, r5
    jsr @r14
    add #0x70, r5
    bra .L_0602BE08
    nop
.L_0602BDF2:
    mov.b @r3, r0
    cmp/eq #0x3, r0
    bf .L_0602BE08
    mov.l .L_pool_0602BEDC, r5
    jsr @r10
    nop
    mov #0x10, r6
    mov.l .L_pool_0602BEE4, r4
    mov r6, r5
    jsr @r14
    add #0x70, r5
.L_0602BE08:
    mov.l .L_select_ticks_unused_0602BEE8, r2
    mov #0x13, r3
    mov.l .L_course_ticks_unused_0602BEF0, r1
    mov.b r3, @r11
    mov.w r13, @r2
    mov.l .L_car_page_comes_back_0602BEEC, r3
    mov.b r9, @r3
    mov.w r13, @r1
    mov.b r13, @r8
.L_0602BE1A:
    lds.l @r15+, pr
    mov.l .L_choose_car_0602BEF4, r3
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_0602BE2E:
    mov #0x10, r3
    mov.l .L_pool_0602BEB8, r2
    mov #0x3C, r7
    mov.l .L_clear_box_0602BEBC, r1
    mov #0x3F, r6
    mov.l r3, @-r15
    mov #0x0, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x2E, r4
    mov #0x10, r3
    mov.l .L_pool_0602BEC0, r2
    mov #0x3C, r7
    mov.l .L_clear_box_0602BEBC, r1
    mov #0x3F, r6
    mov.l r3, @-r15
    mov #0xC, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x0, r4
    add #0x10, r15
    mov.l .L_pool_0602BEF8, r5
    mov.l .L_pool_0602BEFC, r4
    jsr @r12
    mov #0x10, r6
    mov.l .L_pool_0602BEF8, r5
    mov.l .L_pool_0602BF00, r4
    jsr @r12
    mov #0x10, r6
    mov.l .L_pool_0602BF04, r3
    mov.l .L_pool_0602BEC8, r5
    mov.l .L_pool_0602BF08, r4
    jsr @r10
    mov.l @r3, r6
    mov #0x15, r2
    mov.b r2, @r11
    mov #0x0, r3
    bra .L_0602BFA2
    mov.b r3, @r8
.L_0602BE7C:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra choose_race_type
    mov.l @r15+, r14
.L_0602BE8E:
    mov.l .L_clear_nbg2_0602BF0C, r1
    jsr @r1
    nop
    mov #0x1B, r2
    bra .L_0602BF72
    mov.b r2, @r11
.L_0602BE9A:
    mov.l .L_clear_nbg2_0602BF0C, r2
    jsr @r2
    nop
    mov #0x17, r3
    bra .L_0602BF72
    mov.b r3, @r11
.L_0602BEA6:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra choose_two_player_number
    mov.l @r15+, r14
    .balign 4
.L_pool_0602BEB8:
    .4byte MAP_NBG2
.L_clear_box_0602BEBC:
    .4byte clear_box
.L_pool_0602BEC0:
    .4byte MAP_NBG2_RIGHT
.L_pool_0602BEC4:
    .4byte SELECT_CARS_SIZE
.L_pool_0602BEC8:
    .4byte CHARS_TEXT
.L_pool_0602BECC:
    .4byte SELECT_CARS_CHARS
.L_pool_0602BED0:
    .4byte LINKED_CHARS_SIZE
.L_pool_0602BED4:
    .4byte SELECT_BACK_CHARS
.L_pool_0602BED8:
    .4byte SHARED_MODE
.L_pool_0602BEDC:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602BEE0:
    .4byte SELECT_COLOURS_7
.L_pool_0602BEE4:
    .4byte SELECT_COLOURS_5
.L_select_ticks_unused_0602BEE8:
    .4byte select_ticks_unused
.L_car_page_comes_back_0602BEEC:
    .4byte car_page_comes_back
.L_course_ticks_unused_0602BEF0:
    .4byte course_ticks_unused
.L_choose_car_0602BEF4:
    .4byte choose_car
.L_pool_0602BEF8:
    .4byte CHARS_CAR_1
.L_pool_0602BEFC:
    .4byte MAP_NBG3
.L_pool_0602BF00:
    .4byte MAP_NBG3_RIGHT
.L_pool_0602BF04:
    .4byte SELECT_TYPES_SIZE
.L_pool_0602BF08:
    .4byte SELECT_TYPES_CHARS
.L_clear_nbg2_0602BF0C:
    .4byte clear_nbg2
.L_clear_course_song:
    .4byte clear_course_song
.L_0602BF10:
    mov.l .L_clear_nbg2_0602C008, r3
    jsr @r3
    nop
    mov.l .L_pool_0602C00C, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_0602BF4A
    mov.l .L_pool_0602C010, r5
    mov.l .L_pool_0602C014, r4
    jsr @r12
    mov #0x10, r6
    mov.l .L_pool_0602C010, r5
    mov.l .L_pool_0602C018, r4
    jsr @r12
    mov #0x10, r6
    mov.l .L_pool_0602C01C, r3
    mov.l .L_pool_0602C020, r5
    mov.l .L_pool_0602C024, r4
    jsr @r10
    mov.l @r3, r6
    mov.l .L_pool_0602C028, r2
    mov.l .L_pool_0602C02C, r5
    mov.l .L_pool_0602C030, r4
    jsr @r10
    mov.l @r2, r6
    mov #0x10, r6
    mov.l .L_pool_0602C034, r4
    jsr @r14
    mov #0x70, r5
.L_0602BF4A:
    mov #0x19, r3
    mov.w .L_wpool_0602C006, r2
    mov.b r3, @r11
    mov.l .L_select_countdown_0602C038, r1
    bra .L_0602BF72
    mov.l r2, @r1
.L_0602BF56:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra choose_yes_no
    mov.l @r15+, r14
.L_0602BF68:
    mov.l .L_clear_nbg2_0602C008, r2
    jsr @r2
    nop
    mov #0x1D, r3
    mov.b r3, @r11
.L_0602BF72:
    bra .L_0602BFA2
    mov.b r13, @r8
.L_0602BF76:
    lds.l @r15+, pr
    mov.l .L_load_start_picture_0602C03C, r3
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_0602BF8A:
    bra .L_0602BFA2
    nop
.L_0602BF8E:
    lds.l @r15+, pr
    mov.l .L_link_error_0602C040, r2
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602BFA2:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
