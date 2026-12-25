/* unused_polygon_triangle: CCE's 0602AFBC-0602AFDF
 * polygon_quad for a triangle. It goes on, its registers still on the stack, in
 * unused_polygon_triangle_whole at 0602B01E and unused_polygon_triangle_whole at 0602B028 and
 * unused_polygon_triangle_whole at 0602B050 and unused_light_normal at 0602B6A0 and
 * unused_light_normal at 0602B6C4 and unused_light_normal at 0602B6EC and unused_light_normal at
 * 0602B714 and unused_light_normal at 0602B738 and unused_light_normal at 0602B760. */
    .global unused_polygon_triangle
unused_polygon_triangle:
    bt unused_polygon_triangle_whole
    mov r0, r1
    mova DAT_0602AFC8, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0602AFC8:
DAT_0602AFC8:
    .2byte unused_polygon_triangle_whole - .L_base_0602AFC8
    .2byte .L_0602B6A0 - .L_base_0602AFC8
    .2byte .L_0602B6C4 - .L_base_0602AFC8
    .2byte .L_0602B6EC - .L_base_0602AFC8
    .2byte .L_0602B714 - .L_base_0602AFC8
    .2byte .L_0602B738 - .L_base_0602AFC8
    .2byte .L_0602B760 - .L_base_0602AFC8
    .2byte .L_0602AFD8 - .L_base_0602AFC8
.L_0602AFD8:
    lds.l @r15+, pr
    rts
    nop
    nop
