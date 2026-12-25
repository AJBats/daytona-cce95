/* choose_yes_no: CCE's 0602CBF0-0602D1A7
 * One or both players' choice of two at 002FD5BA, with the link's countdown. What is asked is
 * unknown. */
    .global choose_yes_no
choose_yes_no:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x1, r12
    mov.l .L_yes_no_ticks_0602CC84, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x3, r8
    mov.l .L_flash_count_0602CC78, r9
    sts.l pr, @-r15
    mov.l .L_pool_0602CC70, r2
    add #-0x10, r15
    mov.l .L_yes_no_steps_0602CC7C, r10
    mov r15, r4
    mov.l .L_yes_no_choices_0602CC80, r11
    add #0x8, r4
    mov.l .L_select_substep_0602CC88, r1
    mov r4, r3
    mov.l r3, @r15
    add #0x4, r4
    mov.w @(4, r2), r0
    extu.w r0, r0
    mov.l r0, @r3
    mov.l r4, @(4, r15)
    mov.l .L_pool_0602CC74, r3
    mov.w @(4, r3), r0
    extu.w r0, r0
    mov.l r0, @r4
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602CC8C
    mov #0x0, r14
    cmp/eq #0x1, r0
    bf .L_0602CC3E
    bra .L_0602CD40
    nop
.L_0602CC3E:
    cmp/eq #0x2, r0
    bf .L_0602CC46
    bra .L_0602D11C
    nop
.L_0602CC46:
    cmp/eq #0x3, r0
    bf .L_0602CC4E
    bra .L_0602D160
    nop
.L_0602CC4E:
    bra .L_0602D194
    nop
.L_wpool_0602CC52:
    .2byte 0x00D0
.L_wpool_0602CC54:
    .2byte 0x00A0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602CC58:
    .4byte SHARED_CATCH_UP
.L_pool_0602CC5C:
    .4byte CHARS_TEXT
.L_pool_0602CC60:
    .4byte MAP_NBG2
.L_pool_0602CC64:
    .4byte SELECT_ON_MAP
.L_draw_picture_0602CC68:
    .4byte draw_picture
.L_pool_0602CC6C:
    .4byte SELECT_OFF_MAP
.L_pool_0602CC70:
    .4byte main_pads
.L_pool_0602CC74:
    .4byte main_pad_2
.L_flash_count_0602CC78:
    .4byte flash_count
.L_yes_no_steps_0602CC7C:
    .4byte yes_no_steps
.L_yes_no_choices_0602CC80:
    .4byte yes_no_choices
.L_yes_no_ticks_0602CC84:
    .4byte yes_no_ticks
.L_select_substep_0602CC88:
    .4byte select_substep
.L_0602CC8C:
    mov.l .L_pool_0602CD8C, r9
    mov #0x4, r1
    mov.l .L_pool_0602CD94, r4
    mov #0x15, r7
    mov.w .L_wpool_0602CD8A, r2
    mov #0x31, r6
    mov.l .L_pool_0602CD90, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0x25, r3
    mov.l .L_draw_picture_0602CD98, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov r9, r5
    add #0x10, r15
    mov.w r14, @r13
    bsr draw_yes_no
    mov #0x0, r4
    mov.l .L_pool_0602CD9C, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_0602CD30
    mov r9, r7
    mov.l .L_draw_number_0602CDA0, r2
    mov #0x1B, r6
    mov.w .L_wpool_0602CD8A, r1
    mov #0x3B, r5
    mov.l r1, @-r15
    jsr @r2
    mov #0x1, r4
    mov #0xC, r1
    mov.l .L_pool_0602CDA4, r4
    mov #0x1B, r7
    mov.w .L_wpool_0602CD8A, r3
    mov #0x32, r6
    mov.l .L_pool_0602CD90, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r8, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_0602CD98, r3
    jsr @r3
    mov r9, r5
    mov.w .L_wpool_0602CD8A, r2
    mov r9, r7
    mov.l .L_draw_number_0602CDA0, r3
    mov #0x1B, r6
    mov.l r2, @-r15
    mov #0x4E, r5
    jsr @r3
    mov #0x2, r4
    mov.w .L_wpool_0602CD8A, r2
    mov #0xC, r1
    mov.l .L_pool_0602CDA4, r4
    mov #0x1B, r7
    mov.l .L_pool_0602CD90, r3
    mov #0x45, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r8, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_0602CD98, r3
    jsr @r3
    mov r9, r5
    mov #0x70, r2
    mov.l .L_pool_0602CDA8, r3
    mov #0x8, r1
    mov.l .L_pool_0602CDAC, r4
    mov #0x2C, r7
    mov.l r2, @-r15
    mov #0x2F, r6
    mov.l r3, @-r15
    mov #0x26, r3
    mov.l .L_draw_picture_0602CD98, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov r9, r5
    add #0x38, r15
    bsr draw_yes_no
    mov #0x1, r4
.L_0602CD30:
    mov.l .L_select_substep_0602CDB0, r2
    mov r14, r0
    mov.b r12, @r2
    mov.b r0, @(1, r10)
    mov.b r0, @r10
    mov.b r0, @(1, r11)
    bra .L_0602D194
    mov.b r0, @r11
.L_0602CD40:
    mov.l .L_pool_0602CD9C, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bt .L_0602CD4C
    bra .L_0602D078
    nop
.L_0602CD4C:
    mov.l .L_select_countdown_0602CDB4, r3
    mov.l @r3, r1
    mov.l .L_pool_0602CDB8, r2
    add #0x3B, r1
    jsr @r2
    mov #0x3C, r0
    bsr draw_countdown
    mov r0, r4
    mov.l .L_select_countdown_0602CDB4, r3
    mov.l @r3, r2
    add #-0x1, r2
    cmp/pz r2
    mov.l r2, @r3
    bt/s .L_0602CD6E
    mov r10, r4
    mov.l .L_select_countdown_0602CDB4, r1
    mov.l r14, @r1
.L_0602CD6E:
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_0602CDBC
    add #0x1, r4
    cmp/eq #0x1, r0
    bf .L_0602CD7E
    bra .L_0602CE88
    nop
.L_0602CD7E:
    cmp/eq #0x2, r0
    bf .L_0602CD86
    bra .L_0602CED6
    nop
.L_0602CD86:
    bra .L_0602CF02
    nop
.L_wpool_0602CD8A:
    .2byte 0x00B0
    .balign 4
.L_pool_0602CD8C:
    .4byte MAP_NBG2
.L_pool_0602CD90:
    .4byte CHARS_TEXT
.L_pool_0602CD94:
    .4byte SELECT_SLOW_CAR_BOOST_MAP
.L_draw_picture_0602CD98:
    .4byte draw_picture
.L_pool_0602CD9C:
    .4byte SHARED_MODE
.L_draw_number_0602CDA0:
    .4byte draw_number
.L_pool_0602CDA4:
    .4byte SELECT_PLAYER_MAP
.L_pool_0602CDA8:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602CDAC:
    .4byte XBAND_BOOST_NOTE_MAP
.L_select_substep_0602CDB0:
    .4byte select_substep
.L_select_countdown_0602CDB4:
    .4byte select_countdown
.L_pool_0602CDB8:
    .4byte main_divide_long
.L_0602CDBC:
    mov.l @r15, r3
    mov.w .L_wpool_0602CE60, r2
    mov.l @r3, r1
    tst r2, r1
    bt .L_0602CDE0
    mov.b @r11, r3
    tst r3, r3
    bf .L_0602CDD6
    mov.l .L_pool_0602CE68, r3
    mov #0x1, r6
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602CDD6:
    mov.b r12, @r11
    bsr draw_yes_no
    mov #0x0, r4
    bra .L_0602CE00
    nop
.L_0602CDE0:
    mov.l @r15, r1
    mov.w .L_wpool_0602CE62, r3
    mov.l @r1, r1
    tst r3, r1
    bt .L_0602CE04
    mov.b @r11, r0
    cmp/eq #0x1, r0
    bf .L_0602CDFA
    mov.l .L_pool_0602CE68, r1
    mov #0x1, r6
    mov r6, r5
    jsr @r1
    mov #0x0, r4
.L_0602CDFA:
    mov.b r14, @r11
    bsr draw_yes_no
    mov r14, r4
.L_0602CE00:
    bra .L_0602CF02
    mov.w r14, @r13
.L_0602CE04:
    mov.l .L_pool_0602CE6C, r5
    mov.w @(2, r5), r0
    mov.w .L_wpool_0602CE64, r1
    extu.w r0, r5
    tst r5, r1
    bf .L_0602CE26
    mov.w .L_wpool_0602CE66, r2
    tst r5, r2
    bf .L_0602CE26
    mov.l .L_start_pressed_0602CE70, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602CE26
    mov.l .L_select_countdown_0602CE74, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602CF02
.L_0602CE26:
    mov.b @r4, r3
    cmp/ge r12, r3
    bf .L_0602CE36
    mov.l .L_yes_no_choice_2_0602CE78, r3
    mov.b @r3, r2
    cmp/eq r12, r2
    bf .L_0602CE36
    mov.b r12, @r11
.L_0602CE36:
    mov #0x3, r6
    mov.l .L_pool_0602CE68, r3
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    bsr draw_yes_no
    mov #0x0, r4
    mov.b r12, @r10
    mov #0x0, r3
    mov.l .L_pool_0602CE7C, r1
    mov.w r14, @r13
    mov.b r3, @r9
    mov.b @r1, r2
    tst r2, r2
    bf .L_0602CE5A
    mov.l .L_lit_cycle_speed_0602CE80, r3
    bra .L_0602CF02
    mov.l r8, @r3
.L_0602CE5A:
    mov.l .L_rival_cycle_speed_0602CE84, r0
    bra .L_0602CF02
    mov.l r8, @r0
.L_wpool_0602CE60:
    .2byte 0x1000
.L_wpool_0602CE62:
    .2byte 0x2000
.L_wpool_0602CE64:
    .2byte 0x0400
.L_wpool_0602CE66:
    .2byte 0x0200
    .balign 4
.L_pool_0602CE68:
    .4byte main_play_sound
.L_pool_0602CE6C:
    .4byte main_pads
.L_start_pressed_0602CE70:
    .4byte start_pressed
.L_select_countdown_0602CE74:
    .4byte select_countdown
.L_yes_no_choice_2_0602CE78:
    .4byte yes_no_choice_2
.L_pool_0602CE7C:
    .4byte SHARED_MENU_PLAYER
.L_lit_cycle_speed_0602CE80:
    .4byte lit_cycle_speed
.L_rival_cycle_speed_0602CE84:
    .4byte rival_cycle_speed
.L_0602CE88:
    mov.b @r4, r2
    cmp/ge r12, r2
    bf .L_0602CE98
    mov.l .L_yes_no_choice_2_0602CF40, r2
    mov.b @r2, r3
    cmp/eq r12, r3
    bf .L_0602CE98
    mov.b r12, @r11
.L_0602CE98:
    bsr draw_yes_no
    mov #0x0, r4
    mov.w @r13, r2
    add #0x1, r2
    mov.w r2, @r13
    mov #0xA, r2
    mov.w @r13, r3
    cmp/gt r2, r3
    bf .L_0602CF02
    mov.w r14, @r13
    mov.b @r9, r1
    add #0x1, r1
    mov.b r1, @r9
    mov.b @r9, r3
    cmp/gt r8, r3
    bf .L_0602CF02
    mov.l .L_pool_0602CF44, r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_0602CEC8
    mov.l .L_lit_cycle_speed_0602CF48, r3
    mov.l .L_lit_cycle_place_0602CF4C, r2
    bra .L_0602CECE
    mov.l r14, @r3
.L_0602CEC8:
    mov.l .L_rival_cycle_speed_0602CF50, r3
    mov.l r14, @r3
    mov.l .L_rival_cycle_place_0602CF54, r2
.L_0602CECE:
    mov #0x2, r3
    mov.b r14, @r2
    bra .L_0602CF02
    mov.b r3, @r10
.L_0602CED6:
    mov.b @r4, r1
    cmp/ge r12, r1
    bf .L_0602CEE6
    mov.l .L_yes_no_choice_2_0602CF40, r2
    mov.b @r2, r3
    cmp/eq r12, r3
    bf .L_0602CEE6
    mov.b r12, @r11
.L_0602CEE6:
    bsr draw_yes_no
    mov #0x0, r4
    mov.b @(1, r10), r0
    cmp/eq #0x2, r0
    bf .L_0602CF02
    mov.b @r11, r2
    mov.l .L_pool_0602CF58, r3
    mov.b r2, @r3
    mov.l .L_start_fade_out_0602CF5C, r2
    jsr @r2
    mov.w r14, @r13
    mov.l .L_select_substep_0602CF60, r2
    mov #0x2, r3
    mov.b r3, @r2
.L_0602CF02:
    mov r11, r4
    mov.b @(1, r10), r0
    cmp/eq #0x0, r0
    bt/s .L_0602CF1C
    add #0x1, r4
    cmp/eq #0x1, r0
    bt .L_0602CFE0
    cmp/eq #0x2, r0
    bf .L_0602CF18
    bra .L_0602D060
    nop
.L_0602CF18:
    bra .L_0602D194
    nop
.L_0602CF1C:
    mov.l @(4, r15), r3
    mov.w .L_wpool_0602CF3E, r2
    mov.l @r3, r1
    tst r2, r1
    bt .L_0602CF68
    mov.b @r4, r3
    tst r3, r3
    bf .L_0602CF36
    mov.l .L_pool_0602CF64, r3
    mov #0x1, r6
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602CF36:
    mov r12, r0
    mov.b r0, @(1, r11)
    bra .L_0602D09A
    mov r0, r4
.L_wpool_0602CF3E:
    .2byte 0x1000
    .balign 4
.L_yes_no_choice_2_0602CF40:
    .4byte yes_no_choice_2
.L_pool_0602CF44:
    .4byte SHARED_MENU_PLAYER
.L_lit_cycle_speed_0602CF48:
    .4byte lit_cycle_speed
.L_lit_cycle_place_0602CF4C:
    .4byte lit_cycle_place
.L_rival_cycle_speed_0602CF50:
    .4byte rival_cycle_speed
.L_rival_cycle_place_0602CF54:
    .4byte rival_cycle_place
.L_pool_0602CF58:
    .4byte SHARED_CATCH_UP
.L_start_fade_out_0602CF5C:
    .4byte start_fade_out
.L_select_substep_0602CF60:
    .4byte select_substep
.L_pool_0602CF64:
    .4byte main_play_sound
.L_0602CF68:
    mov.l @(4, r15), r3
    mov.w .L_wpool_0602D036, r1
    mov.l @r3, r3
    tst r1, r3
    bt .L_0602CF8A
    mov.b @r4, r0
    cmp/eq #0x1, r0
    bf .L_0602CF82
    mov.l .L_pool_0602D03C, r3
    mov #0x1, r6
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602CF82:
    mov r14, r0
    mov.b r0, @(1, r11)
    bra .L_0602D09A
    mov #0x1, r4
.L_0602CF8A:
    mov.l .L_pool_0602D040, r5
    mov.w .L_wpool_0602D038, r3
    mov.w @(2, r5), r0
    extu.w r0, r5
    tst r5, r3
    bf .L_0602CFA8
    mov.w .L_wpool_0602D03A, r2
    tst r5, r2
    bf .L_0602CFA8
    mov.l .L_select_countdown_0602D044, r0
    mov.l @r0, r3
    tst r3, r3
    bt .L_0602CFA8
    bra .L_0602D194
    nop
.L_0602CFA8:
    mov.b @r10, r3
    cmp/ge r12, r3
    bf .L_0602CFB8
    mov.l .L_yes_no_choices_0602D048, r3
    mov.b @r3, r2
    cmp/eq r12, r2
    bf .L_0602CFB8
    mov.b r12, @r4
.L_0602CFB8:
    mov.l .L_pool_0602D03C, r3
    mov #0x3, r6
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    bsr draw_yes_no
    mov #0x1, r4
    mov #0x1, r0
    mov.l .L_pool_0602D04C, r3
    mov.b r0, @(1, r10)
    mov.w r14, @r13
    mov.b r14, @r9
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602CFDA
    bra .L_0602D0F8
    nop
.L_0602CFDA:
    mov.l .L_rival_cycle_speed_0602D050, r0
    bra .L_0602D194
    mov.l r8, @r0
.L_0602CFE0:
    mov.b @r10, r2
    cmp/ge r12, r2
    bf .L_0602CFF0
    mov.l .L_yes_no_choices_0602D048, r2
    mov.b @r2, r3
    cmp/eq r12, r3
    bf .L_0602CFF0
    mov.b r12, @r4
.L_0602CFF0:
    bsr draw_yes_no
    mov #0x1, r4
    mov.w @r13, r2
    add #0x1, r2
    mov.w r2, @r13
    mov #0xA, r2
    mov.w @r13, r3
    cmp/gt r2, r3
    bt .L_0602D006
    bra .L_0602D194
    nop
.L_0602D006:
    mov.w r14, @r13
    mov.b @r9, r1
    add #0x1, r1
    mov.b r1, @r9
    mov.b @r9, r3
    cmp/gt r8, r3
    bt .L_0602D018
    bra .L_0602D194
    nop
.L_0602D018:
    mov.l .L_pool_0602D04C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602D028
    mov.l .L_lit_cycle_speed_0602D054, r0
    mov.l .L_lit_cycle_place_0602D058, r2
    bra .L_0602D02E
    mov.l r14, @r0
.L_0602D028:
    mov.l .L_rival_cycle_speed_0602D050, r1
    mov.l r14, @r1
    mov.l .L_rival_cycle_place_0602D05C, r2
.L_0602D02E:
    mov #0x2, r0
    mov.b r14, @r2
    bra .L_0602D194
    mov.b r0, @(1, r10)
.L_wpool_0602D036:
    .2byte 0x2000
.L_wpool_0602D038:
    .2byte 0x0400
.L_wpool_0602D03A:
    .2byte 0x0200
    .balign 4
.L_pool_0602D03C:
    .4byte main_play_sound
.L_pool_0602D040:
    .4byte main_pad_2
.L_select_countdown_0602D044:
    .4byte select_countdown
.L_yes_no_choices_0602D048:
    .4byte yes_no_choices
.L_pool_0602D04C:
    .4byte SHARED_MENU_PLAYER
.L_rival_cycle_speed_0602D050:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602D054:
    .4byte lit_cycle_speed
.L_lit_cycle_place_0602D058:
    .4byte lit_cycle_place
.L_rival_cycle_place_0602D05C:
    .4byte rival_cycle_place
.L_0602D060:
    mov.b @r10, r2
    cmp/ge r12, r2
    bf .L_0602D070
    mov.l .L_yes_no_choices_0602D13C, r2
    mov.b @r2, r3
    cmp/eq r12, r3
    bf .L_0602D070
    mov.b r12, @r4
.L_0602D070:
    bsr draw_yes_no
    mov #0x1, r4
    bra .L_0602D194
    nop
.L_0602D078:
    mov.l .L_pool_0602D140, r0
    mov.b @r0, r4
    mov.l @r15, r3
    mov.w .L_wpool_0602D130, r1
    mov.l @r3, r3
    tst r1, r3
    bt .L_0602D0A2
    tst r4, r4
    bf .L_0602D094
    mov #0x1, r6
    mov.l .L_pool_0602D144, r3
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602D094:
    mov.l .L_pool_0602D140, r2
    mov #0x0, r4
    mov.b r12, @r2
.L_0602D09A:
    bsr draw_yes_no
    nop
    bra .L_0602D0C4
    nop
.L_0602D0A2:
    mov.l @r15, r3
    mov.w .L_wpool_0602D132, r0
    mov.l @r3, r3
    tst r0, r3
    bt .L_0602D0C8
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_0602D0BC
    mov #0x1, r6
    mov.l .L_pool_0602D144, r2
    mov r6, r5
    jsr @r2
    mov #0x0, r4
.L_0602D0BC:
    mov.l .L_pool_0602D140, r3
    mov.b r14, @r3
    bsr draw_yes_no
    mov r14, r4
.L_0602D0C4:
    bra .L_0602D194
    mov.w r14, @r13
.L_0602D0C8:
    mov.l .L_pool_0602D148, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602D134, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_0602D0E2
    mov.w .L_wpool_0602D136, r2
    tst r4, r2
    bf .L_0602D0E2
    mov.l .L_start_pressed_0602D14C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602D0FE
.L_0602D0E2:
    mov #0x3, r6
    mov.l .L_pool_0602D144, r3
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_select_substep_0602D150, r2
    mov.b r8, @r2
    mov.w r14, @r13
    mov.b r14, @r9
    mov.l .L_rival_cycle_speed_0602D154, r3
    mov.l r8, @r3
.L_0602D0F8:
    mov.l .L_lit_cycle_speed_0602D158, r1
    bra .L_0602D194
    mov.l r8, @r1
.L_0602D0FE:
    mov.l .L_pool_0602D148, r3
    mov.w .L_wpool_0602D138, r2
    mov.w @(2, r3), r0
    extu.w r0, r0
    tst r2, r0
    bt .L_0602D194
    mov #0x0, r6
    mov.l .L_pool_0602D144, r1
    mov #0x1, r5
    jsr @r1
    mov r6, r4
    mov.l .L_select_state_0602D15C, r2
    mov #0x16, r3
    bra .L_0602D194
    mov.b r3, @r2
.L_0602D11C:
    mov.w @r13, r0
    add #0x1, r0
    mov.w r0, @r13
    mov.w @r13, r0
    cmp/eq #0x55, r0
    bf .L_0602D194
    mov.l .L_select_state_0602D15C, r2
    mov #0x1C, r0
    bra .L_0602D194
    mov.b r0, @r2
.L_wpool_0602D130:
    .2byte 0x1000
.L_wpool_0602D132:
    .2byte 0x2000
.L_wpool_0602D134:
    .2byte 0x0400
.L_wpool_0602D136:
    .2byte 0x0200
.L_wpool_0602D138:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_yes_no_choices_0602D13C:
    .4byte yes_no_choices
.L_pool_0602D140:
    .4byte SHARED_CATCH_UP
.L_pool_0602D144:
    .4byte main_play_sound
.L_pool_0602D148:
    .4byte main_pads
.L_start_pressed_0602D14C:
    .4byte start_pressed
.L_select_substep_0602D150:
    .4byte select_substep
.L_rival_cycle_speed_0602D154:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602D158:
    .4byte lit_cycle_speed
.L_select_state_0602D15C:
    .4byte select_state
.L_0602D160:
    mov.w @r13, r2
    add #0x1, r2
    mov.w r2, @r13
    mov #0xA, r2
    mov.w @r13, r0
    cmp/gt r2, r0
    bf .L_0602D194
    mov.w r14, @r13
    mov.b @r9, r0
    add #0x1, r0
    mov.b r0, @r9
    mov.b @r9, r3
    cmp/gt r8, r3
    bf .L_0602D194
    mov.l .L_pool_0602D290, r3
    mov.b r14, @r3
    mov.l .L_start_fade_out_0602D294, r1
    jsr @r1
    mov.w r14, @r13
    mov #0x2, r3
    mov.l .L_select_substep_0602D298, r2
    mov.b r3, @r2
    mov.l .L_rival_cycle_speed_0602D29C, r1
    mov.l r12, @r1
    mov.l .L_lit_cycle_speed_0602D2A0, r3
    mov.l r12, @r3
.L_0602D194:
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
