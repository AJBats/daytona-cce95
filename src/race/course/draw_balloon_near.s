/* draw_balloon_near: CCE's 060438C8-06043933
 * Draws the first of course 4's seven things that hang in the air and bob, as a solid model. The
 * name is a guess. */
    .global draw_balloon_near
draw_balloon_near:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov.l .L_matrix_push_copy_06043918, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_0604391C, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_06043916, r5
    mov.l .L_in_view_06043920, r3
    jsr @r3
    shll8 r5
    bf .L_06043902
    mov.l .L_pool_06043924, r5
    mov r5, r6
    mov.l .L_matrix_scale_06043928, r3
    jsr @r3
    mov r5, r7
    mov.l .L_pool_0604392C, r5
    mov.l .L_draw_model_clipped_06043930, r0
    jsr @r0
    mov.l @r5, r5
.L_06043902:
    add #-0x30, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06043916:
    .2byte 0x571A
    .balign 4
.L_matrix_push_copy_06043918:
    .4byte matrix_push_copy
.L_matrix_translate_by_0604391C:
    .4byte matrix_translate_by
.L_in_view_06043920:
    .4byte in_view
.L_pool_06043924:
    .4byte 0x00200000
.L_matrix_scale_06043928:
    .4byte matrix_scale
.L_pool_0604392C:
    .4byte OBJECT_MODEL_2A
.L_draw_model_clipped_06043930:
    .4byte draw_model_clipped
