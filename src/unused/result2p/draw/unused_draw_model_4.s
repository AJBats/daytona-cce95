/* unused_draw_model_4: CCE's 0602BAB8-0602BB27
 * Another draw_model, with r6 as extra bits for each polygon's VDP1 draw mode, and its points lit
 * first. The name is a guess. */
    .global unused_draw_model_4
unused_draw_model_4:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr unused_draw_model_begin
    mov.l r6, @-r15
    mov.l @r15+, r6
    mov.l .L_pool_0602BB1C, r0
    or r6, r0
    mov.w r0, @(130, gbr)
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602BB08
    mov.l .L_unused_model_transform_0602BB20, r0
    jsr @r0
    mov r5, r1
    mov.l .L_unused_light_points_0602BB24, r0
    jsr @r0
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    nop
.L_0602BAE8:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602BB08
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    add #0x2, r8
    tst #0x1, r0
    bf .L_0602BB12
    bsr unused_model_quad_2
    nop
.L_0602BB00:
    mov.w @(142, gbr), r0
    dt r0
    bf/s .L_0602BAE8
    mov.w r0, @(142, gbr)
.L_0602BB08:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_0602BB12:
    bsr unused_model_triangle_2
    nop
    bra .L_0602BB00
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0602BB1C:
    .4byte 0x00008000
.L_unused_model_transform_0602BB20:
    .4byte unused_model_transform
.L_unused_light_points_0602BB24:
    .4byte unused_light_points
