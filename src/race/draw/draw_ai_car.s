/* draw_ai_car: CCE's 06040B8C-06040CEF
 * Draws one of the computer's cars: body by distance, wheels and shadow when near. */
    .global draw_ai_car
draw_ai_car:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    stc.l gbr, @-r15
    sts.l pr, @-r15
    ldc r5, gbr
    mov.l .L_matrix_push_copy_06040BCC, r0
    jsr @r0
    mov r4, r5
    stc gbr, r0
    mov.l @(0, r0), r5
    mov.l @(4, r0), r6
    mov.l @(8, r0), r7
    mov.l @(40, gbr), r0
    mov r0, r8
    mov.l .L_matrix_translate_06040BD0, r3
    jsr @r3
    add r0, r6
    mov.w .L_wpool_06040BC8, r5
    mov.l .L_in_view_06040BD4, r3
    jsr @r3
    shll8 r5
    bt/s .L_06040BD8
    mov.w @(14, gbr), r0
    bra .L_06040CCE
    nop
.L_wpool_06040BC8:
    .2byte 0x055B
.L_wpool_06040BCA:
    .2byte 0x0000
    .balign 4
.L_matrix_push_copy_06040BCC:
    .4byte matrix_push_copy
.L_matrix_translate_06040BD0:
    .4byte matrix_translate
.L_in_view_06040BD4:
    .4byte in_view
.L_06040BD8:
    mov.w .L_wpool_06040C5E, r1
    mov.l .L_matrix_rotate_y_06040C60, r3
    jsr @r3
    add r1, r0
    mov.w @(12, gbr), r0
    mov.l .L_matrix_rotate_x_06040C64, r3
    jsr @r3
    neg r0, r0
    mov.w @(16, gbr), r0
    mov.l .L_matrix_rotate_z_06040C68, r3
    jsr @r3
    neg r0, r0
    mov.w @(26, gbr), r0
    mov.l .L_matrix_rotate_y_06040C60, r3
    jsr @r3
    neg r0, r0
    mov.w @(32, gbr), r0
    mov.l .L_matrix_rotate_z_06040C68, r3
    jsr @r3
    or r0, r8
    mov.w @(30, gbr), r0
    mov.l .L_matrix_rotate_y_06040C60, r3
    jsr @r3
    or r0, r8
    mov.w @(28, gbr), r0
    mov.l .L_matrix_rotate_x_06040C64, r3
    jsr @r3
    or r0, r8
    mov.l .L_pool_06040C6C, r14
    mov.b @(18, gbr), r0
    mov.l .L_pool_06040C70, r1
    add #-0x1, r0
    mov.b @r1, r1
    cmp/hs r1, r0
    bt .L_06040C28
    mov r0, r1
    shll r0
    add r1, r0
    shll2 r0
    add r0, r14
.L_06040C28:
    mov.l @(44, r4), r5
    mov #0x19, r0
    swap.w r0, r0
    cmp/gt r5, r0
    bf/s .L_06040C84
    tst r8, r8
    bf .L_06040C3E
    mov.l .L_pool_06040C74, r5
    mov.l .L_draw_model_06040C78, r3
    jsr @r3
    mov.l @r5, r5
.L_06040C3E:
    bsr draw_ai_car_wheels
    nop
    mov.l .L_pool_06040C7C, r1
    mov.l @r1, r1
    mov.l .L_pool_06040C80, r2
    mov.l @(44, gbr), r0
    mov.w @r2, r2
    shlr8 r0
    and #0xF, r0
    shll2 r0
    extu.w r2, r2
    add r2, r0
    mov.w r0, @(4, r1)
    mov #0x0, r2
    bra .L_06040CAC
    mov.l @r14, r5
.L_wpool_06040C5E:
    .2byte 0x8000
    .balign 4
.L_matrix_rotate_y_06040C60:
    .4byte matrix_rotate_y
.L_matrix_rotate_x_06040C64:
    .4byte matrix_rotate_x
.L_matrix_rotate_z_06040C68:
    .4byte matrix_rotate_z
.L_pool_06040C6C:
    .4byte CAR_MODEL_3F
.L_pool_06040C70:
    .4byte AI_CARS_WITH_BODY
.L_pool_06040C74:
    .4byte CAR_MODEL_5
.L_draw_model_06040C78:
    .4byte draw_model
.L_pool_06040C7C:
    .4byte AI_WHEEL_TEXTURE
.L_pool_06040C80:
    .4byte AI_GLASS_PICTURE
.L_06040C84:
    mov #0x32, r0
    swap.w r0, r0
    cmp/gt r5, r0
    bf/s .L_06040CA8
    tst r8, r8
    bf .L_06040C98
    mov.l .L_pool_06040CA0, r5
    mov.l .L_draw_model_06040CA4, r3
    jsr @r3
    mov.l @r5, r5
.L_06040C98:
    mov #0x1, r2
    bra .L_06040CAC
    mov.l @(4, r14), r5
.L_wpool_06040C9E:
    .2byte 0x0000
    .balign 4
.L_pool_06040CA0:
    .4byte CAR_MODEL_5
.L_draw_model_06040CA4:
    .4byte draw_model
.L_06040CA8:
    mov #0x2, r2
    mov.l @(8, r14), r5
.L_06040CAC:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_06040CB6
    add #0x3, r2
.L_06040CB6:
    mov.l .L_pool_06040CE4, r0
    mov.b @(r0, r2), r1
    add #0x1, r1
    mov.b r1, @(r0, r2)
    mov.l .L_draw_model_06040CE8, r3
    mov.b @(19, gbr), r0
    tst r0, r0
    bt/s .L_06040CCA
    mov #0x2, r6
    mov.l .L_draw_model_mode_06040CEC, r3
.L_06040CCA:
    jsr @r3
    nop
.L_06040CCE:
    add #-0x30, r4
    lds.l @r15+, pr
    ldc.l @r15+, gbr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_06040CE4:
    .4byte AI_CARS_DRAWN
.L_draw_model_06040CE8:
    .4byte draw_model
.L_draw_model_mode_06040CEC:
    .4byte draw_model_mode
