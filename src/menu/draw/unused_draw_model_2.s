/* unused_draw_model_2: CCE's 060385F6-06038653
 * Another draw_model, with its own transform and polygon routines. Nothing calls it. The name is a
 * guess. */
    .global unused_draw_model_2
unused_draw_model_2:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_begin
    mov.l r14, @-r15
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0603863C
    bsr unused_transform_points_2
    mov r5, r1
    bsr unused_light_points
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
    nop
.L_0603861C:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0603863C
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_06038646
    mov.w r0, @(130, gbr)
    bsr unused_model_quad_2
    mov.l r7, @-r15
    mov.l @r15+, r7
    dt r7
    bf .L_0603861C
.L_0603863C:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_06038646:
    bsr unused_model_triangle_2
    mov.l r7, @-r15
    mov.l @r15+, r7
    dt r7
    bf .L_0603861C
    bra .L_0603863C
    nop
