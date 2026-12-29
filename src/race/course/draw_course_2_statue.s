/* draw_course_2_statue: CCE's 06043630-060436CF
 * Draws Seaside Galaxy's statue, which a player who stands by it can turn with X
 * (course_objects_step), as in DUSA: turned about y, then x. On his head after a lap driven
 * backwards. The name is a guess.
 *
 * While he tips, a foot dips into his stand. The stand has to hide it, so his faces are then
 * sorted some units farther: the matrix made larger by a factor, place and all, gives the same
 * picture at greater depths. */
    .global draw_course_2_statue
draw_course_2_statue:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov.l .L_matrix_push_copy_060436A8, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_060436AC, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_060436A2, r5
    mov.l .L_in_view_060436B0, r3
    jsr @r3
    shll8 r5
    bf .L_0604368E
    mov.l .L_pool_060436B8, r0
    mov.b @r0, r1
    mov #0x15, r0
    mov.b @(r0, r8), r0  /* 1: on his head */
    or r1, r0
    tst r0, r0
    mov.l @(12, r8), r9  /* the angles, x and y */
    bt statue_angles
    mov.l .L_pool_statue_on_head, r9
statue_angles:
    mov.w .L_wpool_060436A4, r0
    mov.l .L_matrix_rotate_y_060436B4, r3
    jsr @r3
    add r9, r0
    swap.w r9, r0
    exts.w r0, r0
    mov.l .L_matrix_rotate_x_060436BC, r3
    jsr @r3
    nop
    mov.l .L_pool_060436C0, r5
    mov r5, r6
    mov.l .L_matrix_scale_060436C4, r3
    jsr @r3
    mov r5, r7
    swap.w r9, r0
    extu.w r0, r0
    shll r0
    shll16 r0
    tst r0, r0
    bt statue_draw  /* upright or on his head */
    mov.l @(44, r4), r1  /* how far he is */
    mov #0x20, r2
    shlr16 r1
    exts.w r1, r1
    cmp/gt r2, r1
    bf statue_draw
    mov.l .L_pool_statue_divider, r2
    mov.l .L_pool_statue_behind, r0
    mov.l r1, @r2
    mov.l r0, @(4, r2)
    mov #0x1, r5
    shll16 r5
    mov.l @(4, r2), r0
    add r0, r5  /* 1 + the units / how far */
    mov #0xC, r3
statue_behind:
    mov.l @r4, r0
    dmuls.l r0, r5
    dt r3
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @r4
    bf/s statue_behind
    add #0x4, r4
    add #-0x30, r4
statue_draw:
    mov.l .L_pool_060436C8, r5
    mov.l .L_draw_model_clipped_060436CC, r0
    jsr @r0
    mov.l @r5, r5
.L_0604368E:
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
.L_wpool_060436A2:
    .2byte 0x6683
.L_wpool_060436A4:
    .2byte 0x38E3
    .balign 4
.L_matrix_push_copy_060436A8:
    .4byte matrix_push_copy
.L_matrix_translate_by_060436AC:
    .4byte matrix_translate_by
.L_in_view_060436B0:
    .4byte in_view
.L_matrix_rotate_y_060436B4:
    .4byte matrix_rotate_y
.L_pool_060436B8:
    .4byte WENT_BACK
.L_matrix_rotate_x_060436BC:
    .4byte matrix_rotate_x
.L_pool_statue_on_head:
    .4byte 0x80008000
.L_pool_statue_divider:
    .4byte 0xFFFFFF00
.L_pool_statue_behind:
    .4byte 0x00100000  /* 16 units */
.L_pool_060436C0:
    .4byte 0x00200000
.L_matrix_scale_060436C4:
    .4byte matrix_scale
.L_pool_060436C8:
    .4byte OBJECT_MODEL_E
.L_draw_model_clipped_060436CC:
    .4byte draw_model_clipped
