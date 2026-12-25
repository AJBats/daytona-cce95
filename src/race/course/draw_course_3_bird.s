/* draw_course_3_bird: CCE's 060439F4-06043B03
 * Draws one of course 3's 16 things that wait until a car comes near and then fly away, flapping.
 * Eleven short routines that draw a loose thing follow it. The name is a guess. */
    .global draw_course_3_bird
draw_course_3_bird:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov r6, r9
    mov.l .L_matrix_push_copy_06043A40, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_06043A44, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_06043A3E, r5
    mov.l .L_in_view_06043A48, r0
    jsr @r0
    shll8 r5
    bf .L_06043A2A
    mov.l .L_matrix_rotate_y_06043A4C, r3
    jsr @r3
    mov.w @(12, r8), r0
    mov.l .L_draw_model_06043A50, r0
    jsr @r0
    mov r9, r5
.L_06043A2A:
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
.L_wpool_06043A3E:
    .2byte 0x00EC
    .balign 4
.L_matrix_push_copy_06043A40:
    .4byte matrix_push_copy
.L_matrix_translate_by_06043A44:
    .4byte matrix_translate_by
.L_in_view_06043A48:
    .4byte in_view
.L_matrix_rotate_y_06043A4C:
    .4byte matrix_rotate_y
.L_draw_model_06043A50:
    .4byte draw_model
DAT_06043A54:
    mov.l .L_pool_06043A60, r6
    mov.w .L_wpool_06043A5C, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043A5C:
    .2byte 0x02FE
.L_wpool_06043A5E:
    .2byte 0x0000
    .balign 4
.L_pool_06043A60:
    .4byte OBJECT_MODEL_2
DAT_06043A64:
    mov.l .L_pool_06043A70, r6
    mov.w .L_wpool_06043A6C, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043A6C:
    .2byte 0x0494
.L_wpool_06043A6E:
    .2byte 0x0000
    .balign 4
.L_pool_06043A70:
    .4byte OBJECT_MODEL_5
DAT_06043A74:
    mov.l .L_pool_06043A80, r6
    mov.w .L_wpool_06043A7C, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043A7C:
    .2byte 0x042C
.L_wpool_06043A7E:
    .2byte 0x0000
    .balign 4
.L_pool_06043A80:
    .4byte OBJECT_MODEL_6
DAT_06043A84:
    mov.l .L_pool_06043A90, r6
    mov.w .L_wpool_06043A8C, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043A8C:
    .2byte 0x0711
.L_wpool_06043A8E:
    .2byte 0x0000
    .balign 4
.L_pool_06043A90:
    .4byte OBJECT_MODEL_7
DAT_06043A94:
    mov.l .L_pool_06043AA0, r6
    mov.w .L_wpool_06043A9C, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043A9C:
    .2byte 0x0711
.L_wpool_06043A9E:
    .2byte 0x0000
    .balign 4
.L_pool_06043AA0:
    .4byte OBJECT_MODEL_10
DAT_06043AA4:
    mov.l .L_pool_06043AB0, r6
    mov.w .L_wpool_06043AAC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043AAC:
    .2byte 0x0494
.L_wpool_06043AAE:
    .2byte 0x0000
    .balign 4
.L_pool_06043AB0:
    .4byte OBJECT_MODEL_D
DAT_06043AB4:
    mov.l .L_pool_06043AC0, r6
    mov.w .L_wpool_06043ABC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043ABC:
    .2byte 0x0494
.L_wpool_06043ABE:
    .2byte 0x0000
    .balign 4
.L_pool_06043AC0:
    .4byte OBJECT_MODEL_F
DAT_06043AC4:
    mov.l .L_pool_06043AD0, r6
    mov.w .L_wpool_06043ACC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043ACC:
    .2byte 0x0494
.L_wpool_06043ACE:
    .2byte 0x0000
    .balign 4
.L_pool_06043AD0:
    .4byte OBJECT_MODEL_20
DAT_06043AD4:
    mov.l .L_pool_06043AE0, r6
    mov.w .L_wpool_06043ADC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043ADC:
    .2byte 0x0494
.L_wpool_06043ADE:
    .2byte 0x0000
    .balign 4
.L_pool_06043AE0:
    .4byte OBJECT_MODEL_1F
DAT_06043AE4:
    mov.l .L_pool_06043AF0, r6
    mov.w .L_wpool_06043AEC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043AEC:
    .2byte 0x0711
.L_wpool_06043AEE:
    .2byte 0x0000
    .balign 4
.L_pool_06043AF0:
    .4byte OBJECT_MODEL_22
DAT_06043AF4:
    mov.l .L_pool_06043B00, r6
    mov.w .L_wpool_06043AFC, r7
    bra draw_loose_thing
    shll8 r7
.L_wpool_06043AFC:
    .2byte 0x0711
.L_wpool_06043AFE:
    .2byte 0x0000
    .balign 4
.L_pool_06043B00:
    .4byte OBJECT_MODEL_23
