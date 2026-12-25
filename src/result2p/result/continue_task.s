/* continue_task: CCE's 06028402-060286D7
 * Over the modem, the page that asks both players whether to go on: left and right change a
 * player's answer, a button fixes it. The time runs out after 900 ticks. It then says for three
 * seconds what came of it. The question is a picture; that it is this one is read from what
 * follows, the menu or the modem's end. */
    .global continue_task
continue_task:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l .L_pool_06028494, r6
    add #0x10, r14
    mov.l .L_time_left_06028498, r5
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x0, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.b @(2, r14), r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602844A
    mov #0x2, r12
    cmp/eq #0x1, r0
    bt .L_060284A0
    cmp/eq #0x2, r0
    bt .L_060284D0
    cmp/eq #0x3, r0
    bf .L_06028436
    bra .L_060285E4
    nop
.L_06028436:
    cmp/eq #0x4, r0
    bf .L_0602843E
    bra .L_06028640
    nop
.L_0602843E:
    cmp/eq #0x5, r0
    bf .L_06028446
    bra .L_0602866C
    nop
.L_06028446:
    bra .L_0602868C
    nop
.L_0602844A:
    bsr draw_continue_page
    nop
    mov r10, r0
    mov.l .L_pool_0602849C, r3
    mov r14, r4
    mov.b r0, @(8, r14)
    add #0x9, r4
    mov.b r0, @(1, r4)
    mov.b r0, @r4
    mov.b @(2, r14), r0
    add #0x1, r0
    mov.b r0, @(2, r14)
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
    .balign 4
.L_pool_06028474:
    .4byte 0x00040000
.L_pool_06028478:
    .4byte program_end + 0x7C
.L_scroll_vblank_0602847C:
    .4byte scroll_vblank
.L_pool_06028480:
    .4byte main_remove_vblank_routine
.L_result_answer_06028484:
    .4byte result_answer
.L_pool_06028488:
    .4byte main_task_remove
.L_continue_task_0602848C:
    .4byte continue_task
.L_start_task_06028490:
    .4byte start_task
.L_pool_06028494:
    .4byte main_fade_state
.L_time_left_06028498:
    .4byte time_left
.L_pool_0602849C:
    .4byte main_start_fade_in
.L_060284A0:
    mov.b @r6, r3
    tst r3, r3
    bt .L_060284AA
    bra .L_0602868C
    nop
.L_060284AA:
    mov #0x26, r3
    mov.l .L_countdown_column_060285C0, r1
    mov.w .L_wpool_060285B6, r2
    mov.l .L_pool_060285C4, r0
    mov.w r2, @r5
    mov.b r3, @r1
    mov #0x14, r2
    mov.l .L_countdown_vblank_060285C8, r4
    mov.l .L_pool_060285CC, r3
    jsr @r3
    mov.b r2, @r0
    mov.l .L_pool_060285D0, r2
    mov.w r10, @r2
    mov.l .L_pool_060285D4, r3
    mov.w r10, @r3
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_0602868C
    mov.b r0, @(2, r14)
.L_060284D0:
    mov.w .L_wpool_060285B8, r11
    mov.w @r5, r2
    tst r2, r2
    bf .L_06028504
    mov.b @(9, r14), r0
    extu.b r0, r0
    tst r11, r0
    bf .L_060284EA
    mov.b @(9, r14), r0
    mov r0, r5
    add #0x2, r5
    bsr draw_answer
    mov #0x0, r4
.L_060284EA:
    mov.b @(10, r14), r0
    extu.b r0, r0
    tst r11, r0
    bf .L_060284FC
    mov.b @(10, r14), r0
    mov r0, r5
    add #0x2, r5
    bsr draw_answer
    mov #0x1, r4
.L_060284FC:
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_0602851C
    mov.b r0, @(2, r14)
.L_06028504:
    mov r14, r4
    add #0x9, r4
    mov.b @r4, r2
    extu.b r2, r2
    mov.b @(1, r4), r0
    extu.b r0, r0
    and r0, r2
    tst r11, r2
    bt .L_0602851C
    mov.b @(2, r14), r0
    add #0x1, r0
    mov.b r0, @(2, r14)
.L_0602851C:
    mov.l .L_pool_060285D8, r8
    mov r10, r13
    mov.l .L_pool_060285DC, r9
    mov.l .L_pool_060285E0, r10
    bra .L_060285AE
    nop
.L_06028528:
    mov r14, r2
    add #0x9, r2
    add r13, r2
    mov.b @r2, r3
    extu.b r3, r3
    tst r11, r3
    bf .L_060285AC
    mov r13, r1
    mov r13, r3
    shll r1
    add r3, r1
    shll2 r1
    mov.w .L_wpool_060285BA, r3
    exts.b r1, r1
    add r8, r1
    mov.w @(2, r1), r0
    extu.w r0, r0
    tst r3, r0
    bt .L_06028570
    mov r14, r2
    add #0x9, r2
    add r13, r2
    mov.b @r2, r0
    mov #0x1, r6
    xor #0x1, r0
    mov r6, r5
    mov.b r0, @r2
    mov.b @r9, r4
    jsr @r10
    extu.b r4, r4
    mov r14, r5
    add #0x9, r5
    add r13, r5
    mov.b @r5, r5
    bsr draw_answer
    mov r13, r4
.L_06028570:
    mov r13, r2
    mov r13, r3
    shll r2
    add r3, r2
    mov.w .L_wpool_060285BC, r3
    shll2 r2
    exts.b r2, r2
    add r8, r2
    mov.w @(2, r2), r0
    extu.w r0, r0
    tst r3, r0
    bt .L_060285AC
    mov.b @r9, r4
    mov #0x3, r6
    mov #0x1, r5
    jsr @r10
    extu.b r4, r4
    mov r14, r5
    add #0x9, r5
    add r13, r5
    mov.b @r5, r5
    add #0x2, r5
    bsr draw_answer
    mov r13, r4
    mov r14, r3
    add #0x9, r3
    add r13, r3
    mov.b @r3, r0
    or #0x80, r0
    mov.b r0, @r3
.L_060285AC:
    add #0x1, r13
.L_060285AE:
    cmp/ge r12, r13
    bf .L_06028528
    bra .L_0602868C
    nop
.L_wpool_060285B6:
    .2byte 0x0384
.L_wpool_060285B8:
    .2byte 0x0080
.L_wpool_060285BA:
    .2byte 0x3000
.L_wpool_060285BC:
    .2byte 0x0600
    .2byte 0xFFFF
    .balign 4
.L_countdown_column_060285C0:
    .4byte countdown_column
.L_pool_060285C4:
    .4byte program_end + 0x8D
.L_countdown_vblank_060285C8:
    .4byte countdown_vblank
.L_pool_060285CC:
    .4byte main_add_vblank_routine
.L_pool_060285D0:
    .4byte 0x25F800D0
.L_pool_060285D4:
    .4byte 0x25F800D2
.L_pool_060285D8:
    .4byte main_pads
.L_pool_060285DC:
    .4byte SHARED_LINK_PLAYER
.L_pool_060285E0:
    .4byte main_play_sound
.L_060285E4:
    mov #0x7F, r5
    mov r14, r4
    add #0x9, r4
    mov.b @r4, r2
    extu.b r2, r2
    tst r5, r2
    bf .L_06028600
    mov.b @(1, r4), r0
    extu.b r0, r0
    tst r5, r0
    bf .L_06028600
    mov.l .L_DAT_060334F8_060286A4, r4
    bra .L_06028604
    mov #0x1, r0
.L_06028600:
    mov.l .L_DAT_06033878_060286A8, r4
    mov r12, r0
.L_06028604:
    mov.b r0, @(9, r14)
    mov #0x8, r1
    mov.w .L_wpool_0602869E, r3
    mov #0x38, r7
    mov.l .L_pool_060286AC, r2
    mov #0x0, r6
    mov.l r3, @-r15
    mov #0x38, r3
    mov.l r2, @-r15
    mov #0x20, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x10, r3
    mov.l .L_pool_060286B0, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l .L_put_box_060286B4, r3
    jsr @r3
    mov r6, r5
    mov.l .L_countdown_vblank_060286B8, r4
    mov.l .L_pool_060286BC, r2
    jsr @r2
    add #0x1C, r15
    mov.w .L_wpool_060286A0, r0
    mov.b r0, @(8, r14)
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_0602868C
    mov.b r0, @(2, r14)
.L_06028640:
    mov.b @(8, r14), r0
    add #-0x1, r0
    mov.b r0, @(8, r14)
    add #0x1, r0
    extu.b r0, r0
    tst r0, r0
    bf .L_0602868C
    mov.l .L_pool_060286C0, r3
    jsr @r3
    nop
    mov.l .L_pool_060286C4, r2
    jsr @r2
    mov #0x2, r4
    mov.l .L_pool_060286C8, r3
    jsr @r3
    nop
    mov.l .L_pool_060286CC, r2
    mov.w r10, @r2
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_0602868C
    mov.b r0, @(2, r14)
.L_0602866C:
    mov.b @r6, r2
    tst r2, r2
    bf .L_0602868C
    mov.b @(9, r14), r0
    mov.l .L_result_answer_060286D0, r3
    mov.b r0, @r3
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_pool_060286D4, r2
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602868C:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602869E:
    .2byte 0x0180
.L_wpool_060286A0:
    .2byte 0x00B4
    .2byte 0xFFFF
    .balign 4
.L_DAT_060334F8_060286A4:
    .4byte DAT_060334F8
.L_DAT_06033878_060286A8:
    .4byte DAT_06033878
.L_pool_060286AC:
    .4byte 0x00017100
.L_pool_060286B0:
    .4byte 0x25E24000
.L_put_box_060286B4:
    .4byte put_box
.L_countdown_vblank_060286B8:
    .4byte countdown_vblank
.L_pool_060286BC:
    .4byte main_remove_vblank_routine
.L_pool_060286C0:
    .4byte main_fade_cd_out
.L_pool_060286C4:
    .4byte main_set_fade_speed
.L_pool_060286C8:
    .4byte main_start_fade_out
.L_pool_060286CC:
    .4byte main_fade_level
.L_result_answer_060286D0:
    .4byte result_answer
.L_pool_060286D4:
    .4byte main_task_remove
