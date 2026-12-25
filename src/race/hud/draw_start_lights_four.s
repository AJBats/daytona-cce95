/* draw_start_lights_four: CCE's 060440E0-06044137
 * The start lights as four of one model. */
    .global draw_start_lights_four
draw_start_lights_four:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r14
    mov #0x4, r0
.L_060440F4:
    mov.l r0, @-r15
    mov.l .L_matrix_identity_06044128, r0
    jsr @r0
    add #0x30, r4
    mov.l .L_matrix_translate_by_0604412C, r3
    jsr @r3
    mov r14, r5
    mov.l .L_pool_06044130, r5
    mov.l .L_draw_model_06044134, r3
    jsr @r3
    mov.l @r5, r5
    add #-0x30, r4
    mov.l @r15+, r0
    dt r0
    bf/s .L_060440F4
    add #0xC, r14
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06044126:
    .2byte 0x0000
    .balign 4
.L_matrix_identity_06044128:
    .4byte matrix_identity
.L_matrix_translate_by_0604412C:
    .4byte matrix_translate_by
.L_pool_06044130:
    .4byte OBJECT_MODEL_8
.L_draw_model_06044134:
    .4byte draw_model
