/* unused_draw_model_on_slave: CCE's 060384D8-060385D1
 * Has the slave CPU draw a model. Only its own unused call reaches it. */
    .global unused_draw_model_on_slave
unused_draw_model_on_slave:
    mov.l .L_pool_06038510, r3
    mov.l @(0, r3), r0
    tst r0, r0
    bf unused_draw_model
    mov.l .L_DAT_060578F8_06038514, r2
    mov r4, r1
    mov #0xC, r7
.L_060384E6:
    mov.l @r1+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_060384E6
    add #0x4, r2
    mov.l .L_DAT_060578F8_06038514, r1
    mov.l r1, @(4, r3)
    mov.l r5, @(8, r3)
    mova DAT_06038500, r0
    mov.l r0, @(0, r3)
    mov.l .L_pool_06038518, r1
    rts
    mov.w r0, @r1
    .balign 4
DAT_06038500:
    .byte 0xD1, 0x06, 0xE0, 0x11
FUN_06038504:
    mov.b r0, @r1
    mov.l .L_pool_06038520, r1
    mov.l @(4, r1), r4
    bra unused_draw_model
    mov.l @(8, r1), r5
    .2byte 0x0000
    .balign 4
.L_pool_06038510:
    .4byte SLAVE_LIST_END_THROUGH
.L_DAT_060578F8_06038514:
    .4byte DAT_060578F8
.L_pool_06038518:
    .4byte 0x21000000
    .byte 0xFF, 0xFF, 0xFE, 0x92
    .balign 4
.L_pool_06038520:
    .4byte SLAVE_LIST_END
    /* Calls draw_model_mode. Nothing calls it. */
    .global unused_draw_model_mode_call
unused_draw_model_mode_call:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_mode
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
    /* draw_model with r6 as extra bits for each polygon's VDP1 draw mode. */
    .global unused_draw_model_mode
unused_draw_model_mode:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr unused_draw_model_begin
    mov.l r6, @-r15
    mov.l @r15+, r0
    bra .L_06038584
    mov.w r0, @(148, gbr)
    /* Calls draw_model. Nothing calls it. */
    .global unused_draw_model_call
unused_draw_model_call:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
    /* Draws the model at r5 with the matrix at r4: transforms its points, lights it, then makes a
     * VDP1 command of each polygon that faces the camera, while there is room. */
    .global unused_draw_model
unused_draw_model:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_begin
    mov.l r14, @-r15
.L_06038584:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_060385C0
    bsr unused_model_transform
    mov r5, r1
    bsr unused_light_points
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
.L_060385A0:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_060385C0
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_060385CA
    mov.w r0, @(130, gbr)
    bsr unused_model_quad
    mov.l r7, @-r15
    mov.l @r15+, r7
.L_060385BC:
    dt r7
    bf .L_060385A0
.L_060385C0:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_060385CA:
    bsr unused_model_triangle
    mov.l r7, @-r15
    bra .L_060385BC
    mov.l @r15+, r7
