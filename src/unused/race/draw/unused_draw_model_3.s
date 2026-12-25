/* unused_draw_model_3: CCE's 060458D8-06045933
 * Another draw_model, with unused_draw_model_2's transform. Nothing calls it. The name is a
 * guess. */
    .global unused_draw_model_3
unused_draw_model_3:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr draw_model_begin
    mov.l r14, @-r15
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0604591C
    bsr unused_transform_points_2
    mov r5, r1
    bsr light_points
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
.L_060458FC:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0604591C
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_06045926
    mov.w r0, @(130, gbr)
    bsr model_quad
    mov.l r7, @-r15
    mov.l @r15+, r7
    dt r7
    bf .L_060458FC
.L_0604591C:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_06045926:
    bsr model_triangle
    mov.l r7, @-r15
    mov.l @r15+, r7
    dt r7
    bf .L_060458FC
    bra .L_0604591C
    nop
