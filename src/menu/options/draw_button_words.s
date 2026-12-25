/* draw_button_words: CCE's 060325D4-06032E17
 * Draws what each button of pad r4 does, by the pad's type and layout. */
    .global draw_button_words
draw_button_words:
    mov.l r14, @-r15
    mov #0x14, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x18, r15
    mov.b r4, @(r0, r15)
    mov #0x14, r0
    mov.b @(r0, r15), r3
    tst r3, r3
    bf .L_06032634
    bra .L_06032636
    mov #0xC, r14
.L_wpool_060325F6:
    .2byte 0x00DD
    .balign 4
.L_pool_060325F8:
    .4byte SHARED_SECTIONS_SHOWN
.L_pool_060325FC:
    .4byte SHARED_GHOST_CAR
.L_pool_06032600:
    .4byte SHARED_DIFFERENCES_ATTACK
.L_pool_06032604:
    .4byte SHARED_SECTIONS_SHOWN_ATTACK
.L_sound_option_values_06032608:
    .4byte sound_option_values
.L_pool_0603260C:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_06032610:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_06032614:
    .4byte SHARED_SONGS
.L_pool_06032618:
    .4byte main_pause_cd
.L_sound_test_loaded_0603261C:
    .4byte sound_test_loaded
.L_pool_06032620:
    .4byte main_load_sounds
.L_sound_test_bank_06032624:
    .4byte sound_test_bank
.L_sound_test_sound_06032628:
    .4byte sound_test_sound
.L_pool_0603262C:
    .4byte main_stop_sound
.L_pool_06032630:
    .4byte main_play_sound
.L_06032634:
    mov #0x21, r14
.L_06032636:
    mov r14, r7
    mov.l .L_clear_box_0603274C, r1
    mov #0x2B, r6
    mov.w .L_wpool_06032744, r2
    mov r14, r5
    mov.l .L_pool_06032748, r3
    add #0xF, r7
    mov.l r2, @-r15
    mov.l r3, @-r15
    jsr @r1
    mov #0x21, r4
    mov.w .L_wpool_06032744, r3
    mov r14, r7
    mov.l .L_clear_box_0603274C, r1
    mov #0x55, r6
    mov.l .L_pool_06032748, r2
    mov r14, r5
    mov.l r3, @-r15
    add #0x13, r7
    mov.l r2, @-r15
    jsr @r1
    mov #0x4B, r4
    add #0x10, r15
    mov.l .L_pool_06032750, r9
    mov #0x14, r0
    mov.l .L_pool_06032758, r3
    mov r14, r13
    mov.l .L_pool_06032754, r10
    mov r14, r11
    mov.b @(r0, r15), r0
    mov r14, r12
    extu.b r0, r0
    add r3, r0
    mov.l r0, @(8, r15)
    add #0x3, r13
    mov #0x14, r0
    add #0xC, r11
    mov.b @(r0, r15), r0
    add #0x6, r12
    mov r0, r2
    shll r0
    add r2, r0
    exts.b r0, r0
    mov.l .L_pool_0603275C, r2
    mov r14, r8
    add r2, r0
    mov.l r0, @(16, r15)
    mov r14, r0
    add #0x9, r0
    mov.w r0, @r15
    mov r14, r0
    add #0xD, r0
    mov.w r0, @(4, r15)
    mov r14, r0
    add #0x10, r0
    mov.w r0, @(12, r15)
    mov.l @(8, r15), r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt/s .L_060326CE
    add #0xA, r8
    cmp/eq #0x13, r0
    bf .L_060326BA
    bra .L_06032932
    nop
.L_060326BA:
    cmp/eq #0x15, r0
    bf .L_060326C2
    bra .L_06032932
    nop
.L_060326C2:
    cmp/eq #0x16, r0
    bf .L_060326CA
    bra .L_06032B48
    nop
.L_060326CA:
    bra .L_06032DCE
    nop
.L_060326CE:
    mov.l @(8, r15), r4
    bsr pad_layout_group
    mov.b @r4, r4
    mov.l @(16, r15), r2
    extu.b r0, r0
    mov.b @(r0, r2), r0
    cmp/eq #0x0, r0
    bt .L_060326FA
    cmp/eq #0x1, r0
    bt .L_06032774
    cmp/eq #0x2, r0
    bt .L_060327DE
    cmp/eq #0x3, r0
    bf .L_060326EE
    bra .L_06032848
    nop
.L_060326EE:
    cmp/eq #0x4, r0
    bf .L_060326F6
    bra .L_060328B6
    nop
.L_060326F6:
    bra .L_06032DCE
    nop
.L_060326FA:
    mov r14, r7
    mov.l .L_pool_06032760, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032764, r4
    mov r13, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov #0x21, r6
    mov.l .L_pool_06032768, r4
    mov.w @r15, r7
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l @(8, r15), r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_0603276C, r4
    mov r14, r7
    mov.l r4, @r15
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032770, r4
    mov r13, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r12, r7
    mov.l @r15, r4
    mov #0x4B, r6
    bra .L_0603288E
    mov #0xA, r5
.L_wpool_06032744:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_pool_06032748:
    .4byte MAP_NBG3
.L_clear_box_0603274C:
    .4byte clear_box
.L_pool_06032750:
    .4byte OPT_ACCEL_MAP
.L_pool_06032754:
    .4byte OPT_BRAKE_MAP
.L_pool_06032758:
    .4byte main_pad_types
.L_pool_0603275C:
    .4byte SHARED_LAYOUTS_BY_PAD
.L_pool_06032760:
    .4byte OPT_SHIFT_UP_MAP
.L_pool_06032764:
    .4byte OPT_SHIFT_DOWN_MAP
.L_pool_06032768:
    .4byte OPT_NOT_USED_MAP
.L_pool_0603276C:
    .4byte OPT_VIEW_UP_MAP
.L_pool_06032770:
    .4byte OPT_VIEW_DOWN_MAP
.L_06032774:
    mov.l .L_pool_060329AC, r4
    mov r14, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_060329B0, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @r15, r7
    mov #0x21, r6
    mov.l .L_pool_060329B4, r4
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(8, r15), r4
    mov r11, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r14, r7
    mov.l .L_pool_060329B8, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329BC, r4
    mov r13, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r12, r7
    mov.l .L_pool_060329C0, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov #0x4B, r6
    mov.w @(4, r15), r0
    mov #0xA, r5
    mov r0, r7
    bsr draw_button_word
    mov r9, r4
    mov #0x4B, r6
    mov.l .L_pool_060329C4, r4
    mov.w @(12, r15), r0
    mov r0, r7
    bra .L_0603291E
    mov #0xA, r5
.L_060327DE:
    mov r14, r7
    mov.l .L_pool_060329AC, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329B0, r4
    mov r13, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov #0x21, r6
    mov.l .L_pool_060329B4, r4
    mov.w @r15, r7
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l @(8, r15), r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329C4, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_060329B8, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329BC, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l .L_pool_060329C0, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(4, r15), r0
    mov #0x4B, r6
    mov r0, r7
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov.w @(12, r15), r0
    mov #0x4B, r6
    mov r0, r7
    mov #0xA, r5
    bra .L_0603291E
    mov r10, r4
.L_06032848:
    mov.l .L_pool_060329C8, r4
    mov r14, r7
    mov.l r4, @(8, r15)
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(8, r15), r4
    mov r13, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov #0x21, r6
    mov.l .L_pool_060329CC, r4
    mov.w @r15, r7
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329D0, r4
    mov r11, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r14, r7
    mov.l .L_pool_060329D4, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329D8, r4
    mov r13, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r12, r7
    mov.l .L_pool_060329DC, r4
    mov #0x4B, r6
    mov #0xA, r5
.L_0603288E:
    bsr draw_button_word
    nop
    mov r8, r7
    mov.l r10, @r15
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov #0x4B, r6
    mov.w @(4, r15), r0
    mov #0xA, r5
    mov r0, r7
    bsr draw_button_word
    mov r9, r4
    mov #0x4B, r6
    mov.l @r15, r4
    mov.w @(12, r15), r0
    mov r0, r7
    bra .L_0603291E
    mov #0xA, r5
.L_060328B6:
    mov r14, r7
    mov.l .L_pool_060329D0, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329CC, r4
    mov r13, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov #0x21, r6
    mov.l .L_pool_060329B4, r4
    mov.w @r15, r7
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l @(8, r15), r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_060329D8, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov.l .L_pool_060329DC, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l .L_pool_060329C8, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(4, r15), r0
    mov #0x4B, r6
    mov r0, r7
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov.w @(12, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_060329D4, r4
    mov #0xA, r5
    mov r0, r7
.L_0603291E:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_button_word
    mov.l @r15+, r14
.L_06032932:
    mov.l @(8, r15), r4
    bsr pad_layout_group
    mov.b @r4, r4
    mov.l @(16, r15), r2
    extu.b r0, r0
    mov.b @(r0, r2), r0
    cmp/eq #0x0, r0
    bt .L_0603295E
    cmp/eq #0x1, r0
    bt .L_060329E0
    cmp/eq #0x2, r0
    bt .L_06032A30
    cmp/eq #0x3, r0
    bf .L_06032952
    bra .L_06032A80
    nop
.L_06032952:
    cmp/eq #0x4, r0
    bf .L_0603295A
    bra .L_06032AE2
    nop
.L_0603295A:
    bra .L_06032DCE
    nop
.L_0603295E:
    mov r14, r7
    mov.l .L_pool_060329B0, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xC, r5
    mov.l r10, @(4, r15)
    mov r13, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov.l @(4, r15), r4
    mov r12, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_060329CC, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xD, r5
    mov.l .L_pool_060329AC, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l r9, @(4, r15)
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r12, r7
    mov.l @(4, r15), r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    bra .L_06032B2C
    nop
    .balign 4
.L_pool_060329AC:
    .4byte OPT_VIEW_UP_MAP
.L_pool_060329B0:
    .4byte OPT_VIEW_DOWN_MAP
.L_pool_060329B4:
    .4byte OPT_NOT_USED_MAP
.L_pool_060329B8:
    .4byte OPT_GEAR_2_MAP
.L_pool_060329BC:
    .4byte OPT_GEAR_3_MAP
.L_pool_060329C0:
    .4byte OPT_GEAR_4_MAP
.L_pool_060329C4:
    .4byte OPT_GEAR_1_MAP
.L_pool_060329C8:
    .4byte OPT_VIEW_4_MAP
.L_pool_060329CC:
    .4byte OPT_SHIFT_DOWN_MAP
.L_pool_060329D0:
    .4byte OPT_SHIFT_UP_MAP
.L_pool_060329D4:
    .4byte OPT_VIEW_1_MAP
.L_pool_060329D8:
    .4byte OPT_VIEW_2_MAP
.L_pool_060329DC:
    .4byte OPT_VIEW_3_MAP
.L_060329E0:
    mov.l .L_pool_06032C44, r4
    mov r14, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xC, r5
    mov r13, r7
    mov.l .L_pool_06032C48, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C4C, r4
    mov r12, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_06032C50, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xD, r5
    mov.l .L_pool_06032C54, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r12, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov r11, r7
    mov.l .L_pool_06032C58, r4
    mov #0x4B, r6
    bra .L_06032ACE
    mov #0xA, r5
.L_06032A30:
    mov.l .L_pool_06032C44, r4
    mov r14, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xC, r5
    mov r13, r7
    mov.l .L_pool_06032C48, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C4C, r4
    mov r12, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_06032C50, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xD, r5
    mov r14, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov r13, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov.l .L_pool_06032C54, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_06032C58, r4
    mov #0x4B, r6
    bra .L_06032B34
    mov #0xA, r5
.L_06032A80:
    mov.l .L_pool_06032C5C, r4
    mov r14, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xC, r5
    mov r13, r7
    mov.l .L_pool_06032C60, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C64, r4
    mov r12, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_06032C68, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xD, r5
    mov.l .L_pool_06032C6C, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r12, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov r11, r7
    mov.l .L_pool_06032C70, r4
    mov #0x4B, r6
    mov #0xA, r5
.L_06032ACE:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_button_word
    mov.l @r15+, r14
.L_06032AE2:
    mov r14, r7
    mov.l .L_pool_06032C58, r4
    mov #0x21, r6
    mov.l r4, @(4, r15)
    bsr draw_button_word
    mov #0xC, r5
    mov r13, r7
    mov.l .L_pool_06032C50, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(4, r15), r4
    mov r12, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l .L_pool_06032C68, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xD, r5
    mov.l r10, @(4, r15)
    mov r14, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov r13, r7
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r12, r7
    mov.l @(4, r15), r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
.L_06032B2C:
    mov.l .L_pool_06032C70, r4
    mov r11, r7
    mov #0x4B, r6
    mov #0xA, r5
.L_06032B34:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_button_word
    mov.l @r15+, r14
.L_06032B48:
    mov.l @(8, r15), r4
    bsr pad_layout_group
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @(16, r15), r2
    mov.b @(r0, r2), r0
    cmp/eq #0x0, r0
    bt .L_06032B78
    cmp/eq #0x1, r0
    bt .L_06032BDA
    cmp/eq #0x2, r0
    bf .L_06032B64
    bra .L_06032C78
    nop
.L_06032B64:
    cmp/eq #0x3, r0
    bf .L_06032B6C
    bra .L_06032CE4
    nop
.L_06032B6C:
    cmp/eq #0x4, r0
    bf .L_06032B74
    bra .L_06032D52
    nop
.L_06032B74:
    bra .L_06032DCE
    nop
.L_06032B78:
    mov r14, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r13, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov.w @r15, r7
    mov #0x21, r6
    mov.l .L_pool_06032C74, r4
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(8, r15), r4
    mov r11, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r14, r7
    mov.l .L_pool_06032C58, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C68, r4
    mov r13, r7
    mov.l r4, @r15
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l @r15, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l .L_pool_06032C70, r4
    mov #0x4B, r6
    mov.l r4, @r15
    bsr draw_button_word
    mov #0xA, r5
    mov #0x4B, r6
    mov.l @r15, r4
    mov.w @(4, r15), r0
    mov r0, r7
    bra .L_06032CD4
    mov #0xA, r5
.L_06032BDA:
    mov r14, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r13, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov #0x21, r6
    mov.l .L_pool_06032C74, r4
    mov.w @r15, r7
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l @(8, r15), r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C64, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_06032C5C, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032C68, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l .L_pool_06032C70, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(4, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_06032C6C, r4
    mov r0, r7
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(12, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_06032C60, r4
    mov r0, r7
    bra .L_06032DBA
    mov #0xA, r5
    .balign 4
.L_pool_06032C44:
    .4byte OPT_GEAR_3_MAP
.L_pool_06032C48:
    .4byte OPT_GEAR_2_MAP
.L_pool_06032C4C:
    .4byte OPT_GEAR_1_MAP
.L_pool_06032C50:
    .4byte OPT_VIEW_DOWN_MAP
.L_pool_06032C54:
    .4byte OPT_GEAR_4_MAP
.L_pool_06032C58:
    .4byte OPT_VIEW_UP_MAP
.L_pool_06032C5C:
    .4byte OPT_VIEW_3_MAP
.L_pool_06032C60:
    .4byte OPT_VIEW_2_MAP
.L_pool_06032C64:
    .4byte OPT_VIEW_1_MAP
.L_pool_06032C68:
    .4byte OPT_SHIFT_DOWN_MAP
.L_pool_06032C6C:
    .4byte OPT_VIEW_4_MAP
.L_pool_06032C70:
    .4byte OPT_SHIFT_UP_MAP
.L_pool_06032C74:
    .4byte OPT_NOT_USED_MAP
.L_06032C78:
    mov r14, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r13, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov.w @r15, r7
    mov #0x21, r6
    mov.l .L_pool_06032DE4, r4
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(8, r15), r4
    mov r11, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r14, r7
    mov.l .L_pool_06032DE8, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032DEC, r4
    mov r13, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r12, r7
    mov.l .L_pool_06032DF0, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032DF4, r4
    mov r8, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov #0x4B, r6
    mov.l .L_pool_06032DF8, r4
    mov #0xA, r5
    mov.w @(4, r15), r0
    mov r0, r7
.L_06032CD4:
    bsr draw_button_word
    nop
    mov.w @(12, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_06032DFC, r4
    mov r0, r7
    bra .L_06032DBA
    mov #0xA, r5
.L_06032CE4:
    mov.l .L_pool_06032E00, r4
    mov r14, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_06032E04, r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @r15, r7
    mov #0x21, r6
    mov.l .L_pool_06032DE4, r4
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov.l @(8, r15), r4
    mov r11, r7
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r14, r7
    mov.l .L_pool_06032DE8, r4
    mov #0x4B, r6
    mov.l r4, @r15
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_06032DFC, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l @r15, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l r10, @r15
    mov #0x4B, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov #0x4B, r6
    mov.w @(4, r15), r0
    mov #0xA, r5
    mov r0, r7
    bsr draw_button_word
    mov r9, r4
    mov #0x4B, r6
    mov.l @r15, r4
    mov.w @(12, r15), r0
    mov r0, r7
    bra .L_06032DBA
    mov #0xA, r5
.L_06032D52:
    mov r14, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r9, r4
    mov r13, r7
    mov #0x21, r6
    mov #0xA, r5
    bsr draw_button_word
    mov r10, r4
    mov #0x21, r6
    mov.l .L_pool_06032DE4, r4
    mov.w @r15, r7
    mov.l r4, @(8, r15)
    bsr draw_button_word
    mov #0xA, r5
    mov r11, r7
    mov.l @(8, r15), r4
    mov #0x21, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032E08, r4
    mov r14, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r13, r7
    mov.l .L_pool_06032E04, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.l .L_pool_06032E0C, r4
    mov r12, r7
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov r8, r7
    mov.l .L_pool_06032E10, r4
    mov #0x4B, r6
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(4, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_06032E00, r4
    mov r0, r7
    bsr draw_button_word
    mov #0xA, r5
    mov.w @(12, r15), r0
    mov #0x4B, r6
    mov.l .L_pool_06032E14, r4
    mov #0xA, r5
    mov r0, r7
.L_06032DBA:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_button_word
    mov.l @r15+, r14
.L_06032DCE:
    add #0x18, r15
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
.L_pool_06032DE4:
    .4byte OPT_NOT_USED_MAP
.L_pool_06032DE8:
    .4byte OPT_VIEW_UP_MAP
.L_pool_06032DEC:
    .4byte OPT_GEAR_1_MAP
.L_pool_06032DF0:
    .4byte OPT_GEAR_3_MAP
.L_pool_06032DF4:
    .4byte OPT_GEAR_4_MAP
.L_pool_06032DF8:
    .4byte OPT_GEAR_2_MAP
.L_pool_06032DFC:
    .4byte OPT_VIEW_DOWN_MAP
.L_pool_06032E00:
    .4byte OPT_SHIFT_UP_MAP
.L_pool_06032E04:
    .4byte OPT_SHIFT_DOWN_MAP
.L_pool_06032E08:
    .4byte OPT_VIEW_2_MAP
.L_pool_06032E0C:
    .4byte OPT_VIEW_3_MAP
.L_pool_06032E10:
    .4byte OPT_VIEW_4_MAP
.L_pool_06032E14:
    .4byte OPT_VIEW_1_MAP
