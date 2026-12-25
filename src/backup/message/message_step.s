/* message_step: CCE's 0602A5D8-0602A747
 * A message: loads its picture (MESn.DAT), fades it in and waits for a button, and for a question
 * also takes the answer (left and right) to answer_yes. Returns 1 at the button. */
    .global message_step
message_step:
    mov.l r14, @-r15
    exts.b r4, r4
    mov.l r13, @-r15
    tst r4, r4
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov r13, r9
    mov.l .L_pool_0602A6B0, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.w @(2, r10), r0
    mov.l .L_message_state_0602A6B4, r11
    extu.w r0, r10
    bt/s .L_0602A602
    mov #0x1, r12
    mov.b r13, @r11
    mov.l .L_message_shown_0602A6B8, r3
    mov.b r12, @r3
.L_0602A602:
    mov.l .L_messages_loaded_0602A6BC, r8
    mov.l .L_message_ticks_0602A6C0, r14
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt .L_0602A624
    cmp/eq #0x1, r0
    bt .L_0602A69C
    cmp/eq #0x2, r0
    bt .L_0602A6F4
    cmp/eq #0x4, r0
    bt .L_0602A65E
    cmp/eq #0x5, r0
    bf .L_0602A620
    bra .L_0602A732
    nop
.L_0602A620:
    bra .L_0602A734
    nop
.L_0602A624:
    mov.l .L_pool_0602A6C4, r2
    mov.w r13, @r2
    mov.l .L_pool_0602A6C8, r3
    mov.w r13, @r3
    mov.l .L_pool_0602A6CC, r1
    mov.w r13, @r1
    mov.b @r8, r2
    tst r2, r2
    bf .L_0602A640
    mov.l .L_pool_0602A6D0, r5
    mov.l .L_mes_bg_dat_name_0602A6D4, r4
    mov.l .L_pool_0602A6D8, r2
    jsr @r2
    nop
.L_0602A640:
    mov.l .L_pool_0602A6DC, r5
    mov.l .L_message_number_0602A6E0, r3
    mov.l .L_message_files_0602A6E4, r0
    mov.b @r3, r4
    mov.l .L_pool_0602A6D8, r2
    shll2 r4
    jsr @r2
    mov.l @(r0, r4), r4
    mov.l r13, @r14
    mov #0x4, r3
    mov.l .L_start_fade_out_0602A6E8, r2
    jsr @r2
    mov.b r3, @r11
    bra .L_0602A734
    nop
.L_0602A65E:
    mov.l @r14, r2
    add #0x1, r2
    mov r2, r0
    cmp/eq #0x55, r0
    bt/s .L_0602A734
    mov.l r2, @r14
    mov #0x55, r3
    mov.l @r14, r2
    cmp/gt r3, r2
    bf .L_0602A734
    mov.l .L_pool_0602A6EC, r2
    jsr @r2
    nop
    tst r0, r0
    bf .L_0602A734
    mov #0x56, r0
    mov.l r0, @r14
    mov.b @r8, r3
    tst r3, r3
    bf .L_0602A68C
    bsr load_message_colours
    nop
    mov.b r12, @r8
.L_0602A68C:
    mov.b r12, @r11
    bsr draw_message
    mov.l r13, @r14
    mov.l .L_start_fade_in_0602A6F0, r2
    jsr @r2
    nop
    bra .L_0602A734
    nop
.L_0602A69C:
    mov.l @r14, r2
    mov #0x55, r3
    add #0x1, r2
    mov r2, r1
    mov.l r2, @r14
    cmp/gt r3, r1
    bf .L_0602A734
    mov #0x2, r0
    bra .L_0602A734
    mov.b r0, @r11
    .balign 4
.L_pool_0602A6B0:
    .4byte main_pads
.L_message_state_0602A6B4:
    .4byte message_state
.L_message_shown_0602A6B8:
    .4byte message_shown
.L_messages_loaded_0602A6BC:
    .4byte messages_loaded
.L_message_ticks_0602A6C0:
    .4byte message_ticks
.L_pool_0602A6C4:
    .4byte 0x25F80114
.L_pool_0602A6C8:
    .4byte 0x25F80116
.L_pool_0602A6CC:
    .4byte 0x25F80118
.L_pool_0602A6D0:
    .4byte 0x00220000
.L_mes_bg_dat_name_0602A6D4:
    .4byte mes_bg_dat_name
.L_pool_0602A6D8:
    .4byte main_load_file
.L_pool_0602A6DC:
    .4byte 0x00240000
.L_message_number_0602A6E0:
    .4byte message_number
.L_message_files_0602A6E4:
    .4byte message_files
.L_start_fade_out_0602A6E8:
    .4byte start_fade_out
.L_pool_0602A6EC:
    .4byte main_files_loading
.L_start_fade_in_0602A6F0:
    .4byte start_fade_in
.L_0602A6F4:
    mov.l .L_is_question_0602A7F0, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602A71A
    mov.l .L_answer_yes_0602A7F4, r4
    mov.w .L_wpool_0602A7E6, r1
    tst r10, r1
    bt .L_0602A70E
    mov.b r12, @r4
    bsr draw_choices
    mov r12, r4
    bra .L_0602A71A
    nop
.L_0602A70E:
    mov.l .L_pool_0602A7F8, r2
    tst r10, r2
    bt .L_0602A71A
    mov.b r13, @r4
    bsr draw_choices
    mov r13, r4
.L_0602A71A:
    mov.w .L_wpool_0602A7E8, r3
    tst r10, r3
    bf .L_0602A726
    mov.w .L_wpool_0602A7EA, r2
    tst r10, r2
    bt .L_0602A734
.L_0602A726:
    mov #0x3, r3
    mov.l .L_colour_cycle_speed_0602A7FC, r1
    mov #0x5, r2
    mov.l r3, @r1
    bra .L_0602A734
    mov.b r2, @r11
.L_0602A732:
    mov r12, r9
.L_0602A734:
    lds.l @r15+, pr
    exts.b r9, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
