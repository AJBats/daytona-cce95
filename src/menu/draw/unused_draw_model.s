/* unused_draw_model: CCE's 0603857C-060385D1
 * Draws the model at r5 with the matrix at r4: transforms its points, lights it, then makes a VDP1
 * command of each polygon that faces the camera, while there is room. */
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
