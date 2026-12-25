/* choose_two_player_number: CCE's 0602C758-0602CA6D
 * Up and down choose a number, faster when held: in step 1B, the third race type, 1 to 9 (002FD5B8;
 * what it counts is not in the code), else a handicap for one of the players (002FD5B9), up to 15
 * on course 0 and 10 on the others. */
    .global choose_two_player_number
choose_two_player_number:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602C7E4, r4
    mov.w @(4, r4), r0
    mov.l .L_number_lowest_0602C7E0, r8
    extu.w r0, r4
    mov.l .L_number_highest_0602C7D8, r9
    mov.l .L_select_state_0602C7E8, r10
    mov.b @r10, r0
    cmp/eq #0x1B, r0
    bf/s .L_0602C786
    mov #0xA, r5
    mov #0x9, r2
    mov #0x1, r3
    mov.b r2, @r9
    bra .L_0602C79C
    mov.b r3, @r8
.L_0602C786:
    mov.l .L_pool_0602C7EC, r2
    mov.b @r2, r1
    tst r1, r1
    bf .L_0602C794
    mov.b r5, @r9
    bra .L_0602C79A
    mov #-0xA, r3
.L_0602C794:
    mov #0xF, r0
    mov #-0xF, r3
    mov.b r0, @r9
.L_0602C79A:
    mov.b r3, @r8
.L_0602C79C:
    mov.l .L_number_wait_ticks_0602C7F0, r11
    mov.l .L_number_flash_ticks_0602C7F4, r12
    mov.l .L_two_player_number_0602C7F8, r14
    mov.l .L_select_substep_0602C7FC, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602C800
    mov #0x0, r13
    cmp/eq #0x1, r0
    bt .L_0602C884
    cmp/eq #0x2, r0
    bf .L_0602C7BA
    bra .L_0602C9C2
    nop
.L_0602C7BA:
    cmp/eq #0x3, r0
    bf .L_0602C7C2
    bra .L_0602CA08
    nop
.L_0602C7C2:
    bra .L_0602CA5C
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_0602C7C8:
    .4byte SELECT_SEC_MAP
.L_pool_0602C7CC:
    .4byte SELECT_PLAYER_MAP
.L_pool_0602C7D0:
    .4byte SELECT_ARROW_UP_MAP
.L_pool_0602C7D4:
    .4byte SELECT_ARROW_DOWN_MAP
.L_number_highest_0602C7D8:
    .4byte number_highest
.L_clear_box_0602C7DC:
    .4byte clear_box
.L_number_lowest_0602C7E0:
    .4byte number_lowest
.L_pool_0602C7E4:
    .4byte main_pads
.L_select_state_0602C7E8:
    .4byte select_state
.L_pool_0602C7EC:
    .4byte SHARED_COURSE
.L_number_wait_ticks_0602C7F0:
    .4byte number_wait_ticks
.L_number_flash_ticks_0602C7F4:
    .4byte number_flash_ticks
.L_two_player_number_0602C7F8:
    .4byte two_player_number
.L_select_substep_0602C7FC:
    .4byte select_substep
.L_0602C800:
    mov.b @r10, r0
    cmp/eq #0x1B, r0
    bf .L_0602C83A
    mov #0x4, r2
    mov.l .L_pool_0602C8E4, r5
    mov #0x15, r7
    mov.l .L_pool_0602C8E8, r4
    mov.w .L_wpool_0602C8D8, r1
    mov.l .L_pool_0602C8E0, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov #0x17, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602C8EC, r2
    jsr @r2
    mov #0x35, r6
    mov #0x1, r1
    mov.l .L_pool_0602C8F0, r2
    mov.b @r2, r3
    cmp/ge r1, r3
    bt/s .L_0602C832
    add #0x10, r15
    mov.l .L_pool_0602C8F0, r0
    mov.b r1, @r0
.L_0602C832:
    mov.l .L_pool_0602C8F0, r2
    mov.b @r2, r3
    bra .L_0602C876
    mov.w r3, @r14
.L_0602C83A:
    mov #0x4, r2
    mov.l .L_pool_0602C8E4, r5
    mov #0x15, r7
    mov.l .L_pool_0602C8F4, r4
    mov.w .L_wpool_0602C8D8, r0
    mov.l .L_pool_0602C8E0, r3
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov #0x1D, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602C8EC, r2
    jsr @r2
    mov #0x32, r6
    mov.l .L_pool_0602C8F8, r2
    mov.b @r2, r3
    mov.w r3, @r14
    mov.w @r14, r1
    mov.b @r9, r3
    cmp/gt r3, r1
    bf/s .L_0602C86A
    add #0x10, r15
    mov.b @r9, r3
    mov.w r3, @r14
.L_0602C86A:
    mov.w @r14, r2
    mov.b @r8, r3
    cmp/ge r3, r2
    bt .L_0602C876
    mov.b @r8, r3
    mov.w r3, @r14
.L_0602C876:
    bsr draw_two_player_number
    mov.w @r14, r4
    mov #0x1, r3
    mov.l .L_select_substep_0602C8FC, r2
    mov.w r13, @r11
    bra .L_0602CA5C
    mov.b r3, @r2
.L_0602C884:
    mov.w .L_wpool_0602C8DA, r0
    tst r4, r0
    bt .L_0602C8AC
    mov.w @r14, r3
    add #-0x1, r3
    mov.w r3, @r14
    mov.w @r14, r1
    mov.b @r8, r3
    cmp/ge r3, r1
    bt .L_0602C89E
    mov.b @r8, r3
    bra .L_0602C8A8
    mov.w r3, @r14
.L_0602C89E:
    mov #0x1, r6
    mov.l .L_pool_0602C900, r3
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602C8A8:
    bra .L_0602C8D0
    nop
.L_0602C8AC:
    mov.w .L_wpool_0602C8DC, r1
    tst r1, r4
    bt .L_0602C904
    mov.w @r14, r3
    add #0x1, r3
    mov.w r3, @r14
    mov.w @r14, r0
    mov.b @r9, r3
    cmp/gt r3, r0
    bf .L_0602C8C6
    mov.b @r9, r3
    bra .L_0602C8D0
    mov.w r3, @r14
.L_0602C8C6:
    mov #0x1, r6
    mov.l .L_pool_0602C900, r3
    mov r6, r5
    jsr @r3
    mov #0x0, r4
.L_0602C8D0:
    bsr draw_two_player_number
    mov.w @r14, r4
    bra .L_0602C97A
    mov.w r13, @r12
.L_wpool_0602C8D8:
    .2byte 0x00B0
.L_wpool_0602C8DA:
    .2byte 0x2000
.L_wpool_0602C8DC:
    .2byte 0x1000
    .2byte 0xFFFF
    .balign 4
.L_pool_0602C8E0:
    .4byte CHARS_TEXT
.L_pool_0602C8E4:
    .4byte MAP_NBG2
.L_pool_0602C8E8:
    .4byte SELECT_TIME_LAG_MAP
.L_draw_picture_0602C8EC:
    .4byte draw_picture
.L_pool_0602C8F0:
    .4byte SHARED_LEAD_SECONDS
.L_pool_0602C8F4:
    .4byte SELECT_DELAY_TIME_MAP
.L_pool_0602C8F8:
    .4byte SHARED_HANDICAP
.L_select_substep_0602C8FC:
    .4byte select_substep
.L_pool_0602C900:
    .4byte main_play_sound
.L_0602C904:
    mov.l .L_pool_0602C9E0, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602C9D4, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_0602C91E
    mov.w .L_wpool_0602C9D6, r2
    tst r4, r2
    bf .L_0602C91E
    mov.l .L_start_pressed_0602C9E4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602C948
.L_0602C91E:
    mov #0x3, r6
    mov.l .L_pool_0602C9E8, r3
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_select_substep_0602C9EC, r3
    mov #0x3, r1
    mov.l .L_rival_cycle_speed_0602C9F4, r0
    mov #0x3, r2
    mov.b r2, @r3
    mov.w r13, @r12
    mov.l .L_flash_count_0602C9F0, r2
    mov.b r13, @r2
    mov.l r1, @r0
    mov.l .L_lit_cycle_speed_0602C9F8, r3
    mov.l .L_pool_0602C9FC, r2
    mov.l r1, @r3
    jsr @r2
    mov #0x0, r4
    bra .L_0602C97A
    nop
.L_0602C948:
    mov.l .L_pool_0602C9E0, r2
    mov.w @(2, r2), r0
    mov.w .L_wpool_0602C9D8, r3
    extu.w r0, r0
    tst r3, r0
    bt .L_0602C97A
    mov.b @r10, r0
    cmp/eq #0x1B, r0
    bf .L_0602C960
    mov.l .L_pool_0602CA00, r1
    bra .L_0602C964
    mov.b @(1, r14), r0
.L_0602C960:
    mov.b @(1, r14), r0
    mov.l .L_pool_0602CA04, r1
.L_0602C964:
    mov.b r0, @r1
    mov #0x0, r6
    mov.l .L_pool_0602C9E8, r3
    mov #0x1, r5
    jsr @r3
    mov r6, r4
    mov.l .L_pool_0602C9FC, r3
    mov #0x14, r2
    mov.b r2, @r10
    jsr @r3
    mov #0x0, r4
.L_0602C97A:
    mov.l .L_pool_0602C9E0, r2
    mov.w .L_wpool_0602C9DA, r1
    mov.w @r2, r3
    extu.w r3, r3
    tst r1, r3
    bf .L_0602C990
    mov.w @r2, r3
    mov.w .L_wpool_0602C9DC, r0
    extu.w r3, r3
    tst r0, r3
    bt .L_0602C998
.L_0602C990:
    mov.w @r11, r3
    add #0x1, r3
    bra .L_0602C9A0
    mov.w r3, @r11
.L_0602C998:
    mov.w r13, @r11
    mov.l .L_pool_0602C9FC, r3
    jsr @r3
    mov #0x0, r4
.L_0602C9A0:
    mov.w @r11, r2
    mov #0x3C, r3
    cmp/gt r3, r2
    bf .L_0602CA5C
    mov.l .L_pool_0602C9FC, r2
    mov #0x3D, r1
    mov.w r1, @r11
    mov #0x5, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602C9C2:
    mov.w @r12, r1
    add #0x1, r1
    mov.w r1, @r12
    mov.w @r12, r0
    cmp/eq #0x55, r0
    bf .L_0602CA5C
    mov #0x1C, r1
    bra .L_0602CA5C
    mov.b r1, @r10
.L_wpool_0602C9D4:
    .2byte 0x0400
.L_wpool_0602C9D6:
    .2byte 0x0200
.L_wpool_0602C9D8:
    .2byte 0x0100
.L_wpool_0602C9DA:
    .2byte 0x1000
.L_wpool_0602C9DC:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_pool_0602C9E0:
    .4byte main_pads
.L_start_pressed_0602C9E4:
    .4byte start_pressed
.L_pool_0602C9E8:
    .4byte main_play_sound
.L_select_substep_0602C9EC:
    .4byte select_substep
.L_flash_count_0602C9F0:
    .4byte flash_count
.L_rival_cycle_speed_0602C9F4:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602C9F8:
    .4byte lit_cycle_speed
.L_pool_0602C9FC:
    .4byte main_set_pad_repeat
.L_pool_0602CA00:
    .4byte SHARED_LEAD_SECONDS
.L_pool_0602CA04:
    .4byte SHARED_HANDICAP
.L_0602CA08:
    mov.w @r12, r0
    add #0x1, r0
    mov.w r0, @r12
    mov.w @r12, r3
    cmp/gt r5, r3
    bf .L_0602CA5C
    mov.w r13, @r12
    mov.l .L_flash_count_0602CB0C, r3
    mov.b @r3, r1
    add #0x1, r1
    mov.b r1, @r3
    exts.b r1, r1
    mov #0x3, r3
    cmp/gt r3, r1
    bf .L_0602CA5C
    mov #0x1, r0
    mov.l .L_rival_cycle_speed_0602CB10, r1
    mov.l r0, @r1
    mov.l .L_lit_cycle_speed_0602CB14, r3
    mov.l r0, @r3
    mov.b @r10, r0
    cmp/eq #0x1B, r0
    bf .L_0602CA52
    mov.b @(1, r14), r0
    mov.l .L_pool_0602CB18, r3
    mov.b r0, @r3
    mov.l .L_pool_0602CB1C, r2
    mov.b r13, @r2
    mov.l .L_pool_0602CB20, r1
    mov.b r13, @r1
    mov.l .L_start_fade_out_0602CB24, r3
    jsr @r3
    mov.w r13, @r12
    mov #0x2, r2
    mov.l .L_select_substep_0602CB28, r3
    bra .L_0602CA5C
    mov.b r2, @r3
.L_0602CA52:
    mov #0x18, r2
    mov.b @(1, r14), r0
    mov.l .L_pool_0602CB1C, r3
    mov.b r0, @r3
    mov.b r2, @r10
.L_0602CA5C:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
