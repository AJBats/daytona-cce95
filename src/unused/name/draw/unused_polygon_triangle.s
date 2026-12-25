/* unused_polygon_triangle: CCE's 06033C98-06033CBB
 * polygon_quad for a triangle. It goes on, its registers still on the stack, in
 * polygon_triangle_whole at 06033CFA and polygon_triangle_whole at 06033D04 and
 * polygon_triangle_whole at 06033D2C and light_normal at 0603437C and light_normal at 060343A0 and
 * light_normal at 060343C8 and light_normal at 060343F0 and light_normal at 06034414 and
 * light_normal at 0603443C. */
    .global unused_polygon_triangle
unused_polygon_triangle:
    bt polygon_triangle_whole
    mov r0, r1
    mova DAT_06033CA4, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_06033CA4:
DAT_06033CA4:
    .2byte polygon_triangle_whole - .L_base_06033CA4
    .2byte .L_0603437C - .L_base_06033CA4
    .2byte .L_060343A0 - .L_base_06033CA4
    .2byte .L_060343C8 - .L_base_06033CA4
    .2byte .L_060343F0 - .L_base_06033CA4
    .2byte .L_06034414 - .L_base_06033CA4
    .2byte .L_0603443C - .L_base_06033CA4
    .2byte .L_06033CB4 - .L_base_06033CA4
.L_06033CB4:
    lds.l @r15+, pr
    rts
    nop
    nop
