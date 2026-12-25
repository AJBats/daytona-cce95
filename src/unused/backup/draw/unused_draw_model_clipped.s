/* unused_draw_model_clipped: CCE's 0602DCB8-0602DD23
 * Draws a model whose polygons can reach behind the camera or off the screen, as the course's do:
 * clips each one. */
    .global unused_draw_model_clipped
unused_draw_model_clipped:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_begin
    mov.l r14, @-r15
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602DD04
    bsr unused_transform_points_clipped
    mov r5, r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
.L_0602DCD8:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602DD04
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_0602DD10
    mov.w r0, @(130, gbr)
    mov.l r7, @-r15
    bsr unused_load_quad_corners
    mov.l @(28, r14), r1
    bsr unused_quad_near_bits
    nop
    bf .L_0602DCFE
    bsr unused_polygon_quad
    cmp/eq #0x0, r0
.L_0602DCFE:
    mov.l @r15+, r7
    dt r7
    bf .L_0602DCD8
.L_0602DD04:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
    nop
.L_0602DD10:
    mov.l r7, @-r15
    bsr unused_load_triangle_corners
    mov.l @(28, r14), r1
    bsr unused_triangle_near_bits
    nop
    bf .L_0602DCFE
    bsr unused_polygon_triangle
    cmp/eq #0x0, r0
    bra .L_0602DCFE
    nop
