/* unused_polygon_triangle: CCE's 0602DF00-0602DF23
 * polygon_quad for a triangle. It goes on, its registers still on the stack, in
 * unused_polygon_triangle_whole at 0602DF62 and unused_polygon_triangle_whole at 0602DF6C and
 * unused_polygon_triangle_whole at 0602DF94 and unused_light_normal at 0602E5E4 and
 * unused_light_normal at 0602E608 and unused_light_normal at 0602E630 and unused_light_normal at
 * 0602E658 and unused_light_normal at 0602E67C and unused_light_normal at 0602E6A4. */
    .global unused_polygon_triangle
unused_polygon_triangle:
    bt unused_polygon_triangle_whole
    mov r0, r1
    mova DAT_0602DF0C, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0602DF0C:
DAT_0602DF0C:
    .2byte unused_polygon_triangle_whole - .L_base_0602DF0C
    .2byte .L_0602E5E4 - .L_base_0602DF0C
    .2byte .L_0602E608 - .L_base_0602DF0C
    .2byte .L_0602E630 - .L_base_0602DF0C
    .2byte .L_0602E658 - .L_base_0602DF0C
    .2byte .L_0602E67C - .L_base_0602DF0C
    .2byte .L_0602E6A4 - .L_base_0602DF0C
    .2byte .L_0602DF1C - .L_base_0602DF0C
.L_0602DF1C:
    lds.l @r15+, pr
    rts
    nop
    nop
