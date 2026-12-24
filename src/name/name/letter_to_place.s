/* letter_to_place: CCE's 06029A2C-06029B89
 * Moves the letter r4 has taken from the ring to its place among the initials, 12 ticks. Returns 1
 * when it is there. */
    .global letter_to_place
letter_to_place:
    mov.l r14, @-r15
    tst r4, r4
    mov.l .L_pool_06029ABC, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r5, r12
    mov.l .L_pool_06029AA0, r2
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r10
    mov.l .L_pool_06029A94, r1
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0xC, r15
    mov.l .L_flight_state_06029AC0, r13
    mov.l r3, @(8, r15)
    mov.l r2, @r15
    exts.b r12, r3
    mov.l .L_pool_06029A90, r2
    mul.l r2, r3
    sts macl, r3
    add r1, r3
    mov.l r3, @(4, r15)
    bt/s .L_06029A60
    mov r10, r11
    mov.b r10, @r13
.L_06029A60:
    mov.l .L_render_start_both_06029AB4, r3
    jsr @r3
    nop
    bsr draw_ring
    nop
    mov.l .L_flight_ticks_06029AC4, r14
    mov.b @r13, r0
    cmp/eq #0x0, r0
    bt .L_06029AC8
    cmp/eq #0x1, r0
    bt .L_06029AD0
    bra .L_06029B62
    nop
.L_wpool_06029A7A:
    .2byte 0x0800
.L_wpool_06029A7C:
    .2byte 0x8000
    .2byte 0xFFFF
    .balign 4
.L_pool_06029A80:
    .4byte 0x000094A5
.L_pool_06029A84:
    .4byte 0x000098C6
.L_pool_06029A88:
    .4byte 0x00009CE7
.L_matrix_reset_call_06029A8C:
    .4byte matrix_reset_call
.L_pool_06029A90:
    .4byte 0x00015000
.L_pool_06029A94:
    .4byte 0xFFFEA000
.L_matrix_translate_x_06029A98:
    .4byte matrix_translate_x
.L_matrix_translate_y_r5_06029A9C:
    .4byte matrix_translate_y_r5
.L_pool_06029AA0:
    .4byte 0x00073000
.L_matrix_translate_z_r5_06029AA4:
    .4byte matrix_translate_z_r5
.L_pool_06029AA8:
    .4byte 0x00008000
.L_letter_models_06029AAC:
    .4byte letter_models
.L_draw_model_4_call_06029AB0:
    .4byte draw_model_4_call
.L_render_start_both_06029AB4:
    .4byte render_start_both
.L_link_commands_call_06029AB8:
    .4byte link_commands_call
.L_pool_06029ABC:
    .4byte 0x00010000
.L_flight_state_06029AC0:
    .4byte flight_state
.L_flight_ticks_06029AC4:
    .4byte flight_ticks
.L_06029AC8:
    mov #0x1, r3
    mov.b r3, @r13
    bra .L_06029B62
    mov.b r10, @r14
.L_06029AD0:
    mov.b @r14, r1
    mov.l @(4, r15), r3
    mov.l .L_pool_06029BBC, r2
    mul.l r3, r1
    sts macl, r1
    jsr @r2
    mov #0xA, r0
    mov.l r0, @(4, r15)
    mov.b @r14, r1
    mov r1, r2
    shll r1
    add r2, r1
    mov.l .L_pool_06029BBC, r2
    shll8 r1
    shll2 r1
    shll2 r1
    shll2 r1
    shll r1
    neg r1, r1
    jsr @r2
    mov #0xA, r0
    mov.l @(8, r15), r1
    mov.l .L_matrix_reset_call_06029BC0, r3
    add r1, r0
    mov.l r0, @(8, r15)
    jsr @r3
    nop
    mov r0, r13
    mov.l @(4, r15), r5
    mov.l .L_matrix_translate_x_06029BC4, r3
    jsr @r3
    mov r13, r4
    mov.l @(8, r15), r5
    mov.l .L_matrix_translate_y_r5_06029BC8, r3
    jsr @r3
    mov r13, r4
    mov.l @r15, r5
    mov.l .L_matrix_translate_z_r5_06029BCC, r3
    jsr @r3
    mov r13, r4
    mov.l .L_initials_06029BD4, r0
    exts.b r12, r6
    mov.l r6, @r15
    mov #0xF, r2
    mov.l @r15, r3
    exts.b r12, r5
    mov.b @(r0, r5), r5
    neg r6, r6
    mov.l .L_letter_models_06029BD8, r0
    sub r3, r2
    mov.l .L_draw_model_4_call_06029BDC, r3
    add #0x5, r6
    shll8 r6
    shll2 r6
    shll2 r2
    shll2 r2
    shll r2
    or r2, r6
    mov.l .L_pool_06029BD0, r2
    extu.b r5, r5
    or r2, r6
    shll2 r5
    mov.l @(r0, r5), r5
    jsr @r3
    mov r13, r4
    mov.b @r14, r2
    add #0x1, r2
    mov.b r2, @r14
    mov.b @r14, r3
    mov #0xB, r2
    cmp/gt r2, r3
    bf .L_06029B62
    mov #0x1, r11
.L_06029B62:
    mov.l .L_initials_count_06029BE0, r14
    mov.b @r14, r3
    add #-0x1, r3
    bsr draw_initials
    mov.b r3, @r14
    mov.b @r14, r1
    add #0x1, r1
    mov.l .L_link_commands_call_06029BE4, r3
    jsr @r3
    mov.b r1, @r14
    mov r11, r0
    add #0xC, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
