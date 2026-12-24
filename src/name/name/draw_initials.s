/* draw_initials: CCE's 06029B8A-06029BE7
 * Draws the initials entered so far. */
    .global draw_initials
draw_initials:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_initials_count_06029BE0, r13
    mov.b @r13, r3
    cmp/pl r3
    bf .L_06029BB0
    mov.l .L_initials_06029BD4, r12
    bra .L_06029BAA
    mov #0x0, r14
.L_06029BA0:
    mov r12, r0
    mov.b @(r0, r14), r5
    bsr draw_initial
    mov r14, r4
    add #0x1, r14
.L_06029BAA:
    mov.b @r13, r3
    cmp/ge r3, r14
    bf .L_06029BA0
.L_06029BB0:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_06029BBC:
    .4byte main_divide_long
.L_matrix_reset_call_06029BC0:
    .4byte matrix_reset_call
.L_matrix_translate_x_06029BC4:
    .4byte matrix_translate_x
.L_matrix_translate_y_r5_06029BC8:
    .4byte matrix_translate_y_r5
.L_matrix_translate_z_r5_06029BCC:
    .4byte matrix_translate_z_r5
.L_pool_06029BD0:
    .4byte 0x00008000
.L_initials_06029BD4:
    .4byte initials
.L_letter_models_06029BD8:
    .4byte letter_models
.L_draw_model_4_call_06029BDC:
    .4byte draw_model_4_call
.L_initials_count_06029BE0:
    .4byte initials_count
.L_link_commands_call_06029BE4:
    .4byte link_commands_call
