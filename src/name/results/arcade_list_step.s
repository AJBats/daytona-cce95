/* arcade_list_step: CCE's 060289DC-06029043
 * The list of the 20 arcade records after a race: draws it with the new time lit, scrolls it with
 * up and down, and asks for a replay (replay_chosen) where the race was finished. Returns 1 when
 * the player goes on. */
    .global arcade_list_step
arcade_list_step:
    mov.l r14, @-r15
    mov #0x0, r3
    mov.l .L_pool_06028AD8, r5
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov #-0x70, r8
    mov.l .L_list_state_06028ADC, r10
    add #-0x10, r15
    mov.l r3, @(8, r15)
    mov r8, r0
    mov.w .L_wpool_06028ACC, r3
    mov.w r0, @(4, r15)
    mov.w r3, @r15
    mov.w @r5, r7
    bt/s .L_06028A0C
    extu.w r7, r7
    mov #0x0, r3
    mov.b r3, @r10
.L_06028A0C:
    mov.l .L_pool_06028AE0, r9
    mov #0x3, r13
    mov.w .L_wpool_06028ACE, r6
    mov.l .L_window_bottom_06028AE4, r12
    mov.l .L_records_scroll_06028AE8, r11
    and r7, r6
    mov.w .L_wpool_06028AD0, r4
    mov.l .L_records_scroll_y_06028AEC, r14
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_06028A50
    and r7, r4
    cmp/eq #0x1, r0
    bf .L_06028A2C
    bra .L_06028F76
    nop
.L_06028A2C:
    cmp/eq #0x2, r0
    bf .L_06028A34
    bra .L_06028FBA
    nop
.L_06028A34:
    cmp/eq #0x3, r0
    bf .L_06028A3C
    bra .L_06028DDA
    nop
.L_06028A3C:
    cmp/eq #0x5, r0
    bf .L_06028A44
    bra .L_06028FF4
    nop
.L_06028A44:
    cmp/eq #0x6, r0
    bf .L_06028A4C
    bra .L_06029018
    nop
.L_06028A4C:
    bra .L_0602901C
    nop
.L_06028A50:
    mov.l .L_pool_06028AF0, r3
    mov #0x14, r1
    mov.b @r3, r2
    cmp/ge r1, r2
    bt .L_06028A80
    mov.b @r3, r0
    add #-0x4, r0
    mov r0, r2
    shll r0
    add r2, r0
    shll2 r0
    shll r0
    add #-0x70, r0
    mov.w r0, @r14
    mov.w @r14, r2
    cmp/ge r8, r2
    bf .L_06028A80
    mov.w @r14, r2
    mov.w .L_wpool_06028ACC, r0
    cmp/gt r0, r2
    bf .L_06028A84
    mov.w @r15, r2
    bra .L_06028A84
    mov.w r2, @r14
.L_06028A80:
    mov.w @(4, r15), r0
    mov.w r0, @r14
.L_06028A84:
    mov.w @r14, r5
    mov.l .L_set_nbg3_scroll_06028AF4, r3
    jsr @r3
    mov #0x0, r4
    mov.w .L_wpool_06028AD2, r6
    mov #0x0, r5
    mov.l .L_set_window_06028AF8, r3
    mov #0x50, r2
    mov.w r2, @r12
    mov r2, r7
    jsr @r3
    mov r5, r4
    mov.l .L_pool_06028AFC, r3
    mov #0x70, r1
    mov.l .L_pool_06028B00, r0
    mov #0x0, r14
    mov.l .L_pool_06028B0C, r11
    mov #0x0, r2
    mov.l .L_pool_06028B10, r12
    mov #0x10, r8
    mov.w r2, @r3
    mov #0x20, r9
    mov.w r1, @r0
    mov.w .L_wpool_06028AD4, r2
    mov.l .L_pool_06028B04, r1
    mov.w r2, @r1
    mov.w .L_wpool_06028AD6, r3
    mov.l .L_pool_06028B08, r2
    mov.w r3, @r2
.L_06028ABE:
    mov.l .L_pool_06028AF0, r2
    mov.b @r2, r3
    cmp/eq r3, r14
    bf .L_06028B14
    mov.l r9, @r15
    bra .L_06028B16
    nop
.L_wpool_06028ACC:
    .2byte 0x00B0
.L_wpool_06028ACE:
    .2byte 0x1000
.L_wpool_06028AD0:
    .2byte 0x2000
.L_wpool_06028AD2:
    .2byte 0x02BF
.L_wpool_06028AD4:
    .2byte 0x02C0
.L_wpool_06028AD6:
    .2byte 0x012E
    .balign 4
.L_pool_06028AD8:
    .4byte main_pads
.L_list_state_06028ADC:
    .4byte list_state
.L_pool_06028AE0:
    .4byte main_remove_vblank_routine
.L_window_bottom_06028AE4:
    .4byte window_bottom
.L_records_scroll_06028AE8:
    .4byte records_scroll
.L_records_scroll_y_06028AEC:
    .4byte records_scroll_y
.L_pool_06028AF0:
    .4byte SHARED_NEW_PLACE
.L_set_nbg3_scroll_06028AF4:
    .4byte set_nbg3_scroll
.L_set_window_06028AF8:
    .4byte set_window
.L_pool_06028AFC:
    .4byte VDP2_WPSX1
.L_pool_06028B00:
    .4byte VDP2_WPSY1
.L_pool_06028B04:
    .4byte VDP2_WPEX1
.L_pool_06028B08:
    .4byte VDP2_WPEY1
.L_pool_06028B0C:
    .4byte CHARS_TEXT
.L_pool_06028B10:
    .4byte MAP_NBG3
.L_06028B14:
    mov.l r8, @r15
.L_06028B16:
    mov r12, r7
    mov.l .L_draw_two_digits_spaced_06028D14, r2
    mov r14, r6
    mov.l @r15, r3
    mov #0x10, r5
    mov.l r3, @-r15
    shll r6
    mov r14, r3
    add r3, r6
    mov r14, r4
    jsr @r2
    add #0x1, r4
    tst r14, r14
    bf/s .L_06028B3A
    add #0x4, r15
    mov.l .L_pool_06028D18, r4
    bra .L_06028B54
    nop
.L_06028B3A:
    mov r14, r0
    cmp/eq #0x1, r0
    bf .L_06028B46
    mov.l .L_pool_06028D1C, r4
    bra .L_06028B54
    nop
.L_06028B46:
    mov r14, r0
    cmp/eq #0x2, r0
    bf .L_06028B52
    mov.l .L_pool_06028D20, r4
    bra .L_06028B54
    nop
.L_06028B52:
    mov.l .L_pool_06028D24, r4
.L_06028B54:
    mov.l @r15, r2
    mov r14, r7
    mov.l r2, @-r15
    mov r14, r3
    mov.l r11, @-r15
    shll r7
    mov.l r13, @-r15
    mov #0x14, r6
    mov.l r13, @-r15
    add r3, r7
    mov.l r7, @(20, r15)
    mov.l .L_draw_picture_06028D28, r3
    jsr @r3
    mov r12, r5
    mov.l .L_pool_06028D2C, r1
    mov r14, r2
    mov r14, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r2, r1
    mov #0xC, r3
    sub r3, r15
    mov.l @r1, r3
    mov.l r3, @r15
    mov.l @(4, r1), r3
    mov.l r3, @(4, r15)
    mov.l @(8, r1), r3
    mov.l r3, @(8, r15)
    mov.l @(28, r15), r6
    mov.l @(32, r15), r5
    bsr draw_record
    mov #0x1A, r4
    mov.l .L_pool_06028D30, r3
    add #0x1, r14
    mov.b @r3, r2
    cmp/eq r2, r14
    bf/s .L_06028BAA
    add #0x1C, r15
    mov.l r9, @r15
    bra .L_06028BAC
    nop
.L_06028BAA:
    mov.l r8, @r15
.L_06028BAC:
    mov.l @r15, r3
    mov r12, r7
    mov.l .L_draw_two_digits_spaced_06028D14, r2
    mov r14, r6
    mov.l r3, @-r15
    mov #0x10, r5
    mov r14, r3
    shll r6
    add r3, r6
    mov r14, r4
    jsr @r2
    add #0x1, r4
    tst r14, r14
    bf/s .L_06028BD0
    add #0x4, r15
    mov.l .L_pool_06028D18, r4
    bra .L_06028BEA
    nop
.L_06028BD0:
    mov r14, r0
    cmp/eq #0x1, r0
    bf .L_06028BDC
    mov.l .L_pool_06028D1C, r4
    bra .L_06028BEA
    nop
.L_06028BDC:
    mov r14, r0
    cmp/eq #0x2, r0
    bf .L_06028BE8
    mov.l .L_pool_06028D20, r4
    bra .L_06028BEA
    nop
.L_06028BE8:
    mov.l .L_pool_06028D24, r4
.L_06028BEA:
    mov r14, r7
    mov.l @r15, r2
    mov r14, r3
    mov.l r2, @-r15
    shll r7
    mov.l r11, @-r15
    mov #0x14, r6
    mov.l r13, @-r15
    add r3, r7
    mov.l r13, @-r15
    mov.l r7, @(20, r15)
    mov.l .L_draw_picture_06028D28, r3
    jsr @r3
    mov r12, r5
    mov r14, r2
    mov.l .L_pool_06028D2C, r1
    mov r14, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r2, r1
    mov #0xC, r3
    sub r3, r15
    mov.l @r1, r3
    mov.l r3, @r15
    mov.l @(4, r1), r3
    mov.l r3, @(4, r15)
    mov.l @(8, r1), r3
    mov.l r3, @(8, r15)
    mov.l @(28, r15), r6
    mov.l @(32, r15), r5
    bsr draw_record
    mov #0x1A, r4
    add #0x1, r14
    mov.l .L_pool_06028D30, r3
    mov.b @r3, r2
    cmp/eq r2, r14
    bf/s .L_06028C40
    add #0x1C, r15
    mov.l r9, @r15
    bra .L_06028C42
    nop
.L_06028C40:
    mov.l r8, @r15
.L_06028C42:
    mov r12, r7
    mov.l .L_draw_two_digits_spaced_06028D14, r2
    mov r14, r6
    mov.l @r15, r3
    mov #0x10, r5
    mov.l r3, @-r15
    shll r6
    mov r14, r3
    add r3, r6
    mov r14, r4
    jsr @r2
    add #0x1, r4
    tst r14, r14
    bf/s .L_06028C66
    add #0x4, r15
    mov.l .L_pool_06028D18, r4
    bra .L_06028C80
    nop
.L_06028C66:
    mov r14, r0
    cmp/eq #0x1, r0
    bf .L_06028C72
    mov.l .L_pool_06028D1C, r4
    bra .L_06028C80
    nop
.L_06028C72:
    mov r14, r0
    cmp/eq #0x2, r0
    bf .L_06028C7E
    mov.l .L_pool_06028D20, r4
    bra .L_06028C80
    nop
.L_06028C7E:
    mov.l .L_pool_06028D24, r4
.L_06028C80:
    mov.l @r15, r2
    mov r14, r7
    mov.l r2, @-r15
    mov r14, r3
    mov.l r11, @-r15
    shll r7
    mov.l r13, @-r15
    mov #0x14, r6
    mov.l r13, @-r15
    add r3, r7
    mov.l r7, @(20, r15)
    mov.l .L_draw_picture_06028D28, r3
    jsr @r3
    mov r12, r5
    mov.l .L_pool_06028D2C, r1
    mov r14, r2
    mov r14, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r2, r1
    mov #0xC, r3
    sub r3, r15
    mov.l @r1, r3
    mov.l r3, @r15
    mov.l @(4, r1), r3
    mov.l r3, @(4, r15)
    mov.l @(8, r1), r3
    mov.l r3, @(8, r15)
    mov.l @(28, r15), r6
    mov.l @(32, r15), r5
    bsr draw_record
    mov #0x1A, r4
    mov.l .L_pool_06028D30, r3
    add #0x1, r14
    mov.b @r3, r2
    cmp/eq r2, r14
    bf/s .L_06028CD6
    add #0x1C, r15
    mov.l r9, @r15
    bra .L_06028CD8
    nop
.L_06028CD6:
    mov.l r8, @r15
.L_06028CD8:
    mov.l @r15, r3
    mov r12, r7
    mov.l .L_draw_two_digits_spaced_06028D14, r2
    mov r14, r6
    mov.l r3, @-r15
    mov #0x10, r5
    mov r14, r3
    shll r6
    add r3, r6
    mov r14, r4
    jsr @r2
    add #0x1, r4
    tst r14, r14
    bf/s .L_06028CFC
    add #0x4, r15
    mov.l .L_pool_06028D18, r4
    bra .L_06028D36
    nop
.L_06028CFC:
    mov r14, r0
    cmp/eq #0x1, r0
    bf .L_06028D08
    mov.l .L_pool_06028D1C, r4
    bra .L_06028D36
    nop
.L_06028D08:
    mov r14, r0
    cmp/eq #0x2, r0
    bf .L_06028D34
    mov.l .L_pool_06028D20, r4
    bra .L_06028D36
    nop
    .balign 4
.L_draw_two_digits_spaced_06028D14:
    .4byte draw_two_digits_spaced
.L_pool_06028D18:
    .4byte NAMED_ST_MAP
.L_pool_06028D1C:
    .4byte NAMED_ND_MAP
.L_pool_06028D20:
    .4byte NAMED_RD_MAP
.L_pool_06028D24:
    .4byte NAMED_TH_MAP
.L_draw_picture_06028D28:
    .4byte draw_picture
.L_pool_06028D2C:
    .4byte SHARED_TOP_RECORDS
.L_pool_06028D30:
    .4byte SHARED_NEW_PLACE
.L_06028D34:
    mov.l .L_pool_06028E28, r4
.L_06028D36:
    mov r14, r7
    mov.l @r15, r2
    mov r14, r3
    mov.l r2, @-r15
    shll r7
    mov.l r11, @-r15
    mov #0x14, r6
    mov.l r13, @-r15
    add r3, r7
    mov.l r13, @-r15
    mov.l r7, @(20, r15)
    mov.l .L_draw_picture_06028E2C, r3
    jsr @r3
    mov r12, r5
    mov r14, r2
    mov.l .L_pool_06028E30, r1
    mov r14, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r2, r1
    mov #0xC, r3
    sub r3, r15
    mov.l @r1, r3
    mov.l r3, @r15
    mov.l @(4, r1), r3
    mov.l r3, @(4, r15)
    mov.l @(8, r1), r3
    mov.l r3, @(8, r15)
    mov.l @(28, r15), r6
    mov.l @(32, r15), r5
    bsr draw_record
    mov #0x1A, r4
    add #0x1, r14
    mov #0x14, r2
    cmp/ge r2, r14
    bt/s .L_06028D88
    add #0x1C, r15
    bra .L_06028ABE
    nop
.L_06028D88:
    mov.l .L_pool_06028E34, r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_06028DCE
    mov.l .L_pool_06028E38, r2
    mov.w @r2, r3
    mov.l .L_pool_06028E3C, r2
    mov.w @r2, r0
    cmp/hi r0, r3
    bt .L_06028DA4
    mov.l .L_pool_06028E40, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06028DCE
.L_06028DA4:
    mov.l .L_replay_chosen_06028E44, r2
    mov #0x30, r1
    mov.l .L_pool_06028E48, r5
    mov #0x1, r3
    mov.l .L_pool_06028E4C, r4
    mov #0x2D, r7
    mov.b r3, @r2
    mov #0xE, r3
    mov.l .L_draw_picture_06028E2C, r2
    mov.l r1, @-r15
    mov.l r11, @-r15
    mov.l r13, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov #0x3E, r6
    add #0x10, r15
    mov.l .L_replay_chosen_06028E44, r3
    bsr draw_replay_choice
    mov.b @r3, r4
    bra .L_06028DD4
    nop
.L_06028DCE:
    mov #0x0, r2
    mov.l .L_replay_chosen_06028E44, r1
    mov.b r2, @r1
.L_06028DD4:
    mov #0x5, r3
    bra .L_0602901C
    mov.b r3, @r10
.L_06028DDA:
    tst r6, r6
    mov.l .L_pool_06028E50, r12
    bt .L_06028E00
    mov.w @r14, r3
    cmp/gt r8, r3
    bt .L_06028DEA
    bra .L_0602901C
    nop
.L_06028DEA:
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov #0x2, r3
    mov.l .L_pool_06028E54, r2
    mov.b r3, @r10
    jsr @r2
    mov r11, r4
    bra .L_0602901C
    nop
.L_06028E00:
    tst r4, r4
    bt .L_06028E58
    mov.w @r14, r3
    mov.w .L_wpool_06028E26, r2
    cmp/ge r2, r3
    bf .L_06028E10
    bra .L_0602901C
    nop
.L_06028E10:
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov.l .L_pool_06028E54, r3
    mov #0x1, r2
    mov.b r2, @r10
    jsr @r3
    mov r11, r4
    bra .L_0602901C
    nop
.L_wpool_06028E26:
    .2byte 0x00B0
    .balign 4
.L_pool_06028E28:
    .4byte NAMED_TH_MAP
.L_draw_picture_06028E2C:
    .4byte draw_picture
.L_pool_06028E30:
    .4byte SHARED_TOP_RECORDS
.L_pool_06028E34:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06028E38:
    .4byte SHARED_LAPS_DONE
.L_pool_06028E3C:
    .4byte SHARED_RACE_LAPS
.L_pool_06028E40:
    .4byte main_is_replay
.L_replay_chosen_06028E44:
    .4byte replay_chosen
.L_pool_06028E48:
    .4byte MAP_NBG2
.L_pool_06028E4C:
    .4byte NAMED_REPLAY_MAP
.L_pool_06028E50:
    .4byte main_play_sound
.L_pool_06028E54:
    .4byte main_add_vblank_routine
.L_06028E58:
    mov.l .L_replay_chosen_06028F48, r3
    mov.w @(2, r5), r0
    mov.w .L_wpool_06028F40, r2
    extu.w r0, r0
    tst r2, r0
    bt/s .L_06028EA6
    mov.b @r3, r4
    mov.l .L_pool_06028F4C, r1
    mov.b @r1, r3
    tst r3, r3
    bt .L_06028E72
    bra .L_0602901C
    nop
.L_06028E72:
    mov.l .L_pool_06028F50, r3
    mov.w @r3, r2
    mov.l .L_pool_06028F54, r3
    mov.w @r3, r0
    cmp/hi r0, r2
    bt .L_06028E8A
    mov.l .L_pool_06028F58, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bt .L_06028E8A
    bra .L_0602901C
    nop
.L_06028E8A:
    tst r4, r4
    bf .L_06028E96
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
.L_06028E96:
    mov #0x1, r3
    mov.l .L_replay_chosen_06028F48, r2
    mov r3, r4
    mov.b r3, @r2
    bsr draw_replay_choice
    nop
    bra .L_0602901C
    nop
.L_06028EA6:
    mov.w @(2, r5), r0
    mov.l .L_pool_06028F5C, r1
    extu.w r0, r0
    tst r1, r0
    bt .L_06028EF2
    mov.l .L_pool_06028F4C, r3
    mov.b @r3, r2
    tst r2, r2
    bt .L_06028EBC
    bra .L_0602901C
    nop
.L_06028EBC:
    mov.l .L_pool_06028F50, r2
    mov.w @r2, r1
    mov.l .L_pool_06028F54, r3
    mov.w @r3, r0
    cmp/hi r0, r1
    bt .L_06028ED4
    mov.l .L_pool_06028F58, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_06028ED4
    bra .L_0602901C
    nop
.L_06028ED4:
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06028EE2
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
.L_06028EE2:
    mov #0x0, r3
    mov.l .L_replay_chosen_06028F48, r2
    mov r3, r4
    mov.b r3, @r2
    bsr draw_replay_choice
    nop
    bra .L_0602901C
    nop
.L_06028EF2:
    mov.w @(2, r5), r0
    mov.w .L_wpool_06028F42, r3
    extu.w r0, r6
    tst r6, r3
    bf .L_06028F02
    mov.w .L_wpool_06028F44, r2
    tst r6, r2
    bt .L_06028F14
.L_06028F02:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r12
    mov #0x0, r4
    mov #0x6, r2
    mov.l .L_colour_cycle_speed_06028F60, r3
    mov.l r13, @r3
    bra .L_0602901C
    mov.b r2, @r10
.L_06028F14:
    mov.w @(2, r5), r0
    extu.w r0, r0
    mov.w .L_wpool_06028F46, r3
    tst r3, r0
    bf .L_06028F22
    bra .L_0602901C
    nop
.L_06028F22:
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06028F64
    mov #0x1, r6
    mov r6, r5
    jsr @r12
    mov #0x0, r4
    mov.l .L_replay_chosen_06028F48, r2
    mov #0x0, r3
    mov.b r3, @r2
    mov r3, r4
    bsr draw_replay_choice
    nop
    bra .L_0602901C
    nop
.L_wpool_06028F40:
    .2byte 0x4000
.L_wpool_06028F42:
    .2byte 0x0400
.L_wpool_06028F44:
    .2byte 0x0200
.L_wpool_06028F46:
    .2byte 0x0100
    .balign 4
.L_replay_chosen_06028F48:
    .4byte replay_chosen
.L_pool_06028F4C:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06028F50:
    .4byte SHARED_LAPS_DONE
.L_pool_06028F54:
    .4byte SHARED_RACE_LAPS
.L_pool_06028F58:
    .4byte main_is_replay
.L_pool_06028F5C:
    .4byte 0x00008000
.L_colour_cycle_speed_06028F60:
    .4byte colour_cycle_speed
.L_06028F64:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r12
    mov r6, r4
    mov.l .L_colour_cycle_speed_06029038, r3
    mov #0x6, r2
    mov.l r13, @r3
    bra .L_0602901C
    mov.b r2, @r10
.L_06028F76:
    mov.w @r14, r1
    mov.l .L_divide_long_0602903C, r3
    add #0x8, r1
    mov.w r1, @r14
    mov.w @r14, r1
    jsr @r3
    mov #0x18, r0
    cmp/eq #0x10, r0
    bt/s .L_06028F90
    mov r0, r5
    mov r5, r0
    cmp/eq #-0x8, r0
    bf .L_06028FA4
.L_06028F90:
    tst r6, r6
    bf .L_06028FA4
    tst r4, r4
    bf .L_06028FA4
    mov.w @r14, r3
    add #-0x8, r3
    mov.w r3, @r14
    mov.b r13, @r10
    jsr @r9
    mov r11, r4
.L_06028FA4:
    mov.w @r14, r2
    mov.w .L_wpool_06029032, r3
    cmp/gt r3, r2
    bf .L_0602901C
    mov.w @r15, r1
    mov.w r1, @r14
    mov.b r13, @r10
    jsr @r9
    mov r11, r4
    bra .L_0602901C
    nop
.L_06028FBA:
    mov.w @r14, r2
    mov.l .L_divide_long_0602903C, r3
    add #-0x8, r2
    mov.w r2, @r14
    mov.w @r14, r1
    jsr @r3
    mov #0x18, r0
    tst r0, r0
    bf .L_06028FE0
    tst r6, r6
    bf .L_06028FE0
    tst r4, r4
    bf .L_06028FE0
    mov.w @r14, r2
    add #0x8, r2
    mov.w r2, @r14
    mov.b r13, @r10
    jsr @r9
    mov r11, r4
.L_06028FE0:
    mov.w @r14, r3
    cmp/ge r8, r3
    bt .L_0602901C
    mov.w @(4, r15), r0
    mov.w r0, @r14
    mov.b r13, @r10
    jsr @r9
    mov r11, r4
    bra .L_0602901C
    nop
.L_06028FF4:
    mov.w @r12, r2
    add #0xC, r2
    mov.w r2, @r12
    mov.w .L_wpool_06029034, r4
    mov.w @r12, r3
    extu.w r3, r3
    cmp/ge r4, r3
    bf .L_06029008
    mov.w r4, @r12
    mov.b r13, @r10
.L_06029008:
    mov.w @r12, r7
    mov #0x0, r5
    mov.l .L_set_window_06029040, r3
    mov.w .L_wpool_06029036, r6
    jsr @r3
    mov r5, r4
    bra .L_0602901C
    nop
.L_06029018:
    mov #0x1, r3
    mov.l r3, @(8, r15)
.L_0602901C:
    mov.l @(8, r15), r0
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06029032:
    .2byte 0x00B0
.L_wpool_06029034:
    .2byte 0x01E0
.L_wpool_06029036:
    .2byte 0x02BF
    .balign 4
.L_colour_cycle_speed_06029038:
    .4byte colour_cycle_speed
.L_divide_long_0602903C:
    .4byte divide_long
.L_set_window_06029040:
    .4byte set_window
