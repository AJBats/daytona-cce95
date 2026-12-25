/* unused_polygon_quad: CCE's 0602DED4-0602DEFF
 * A four-cornered polygon by its clip result (a jump table), then its commands. It goes on, its
 * registers still on the stack, in unused_polygon_quad_whole at 0602DF24 and
 * unused_polygon_quad_whole at 0602DF26 and unused_polygon_quad_whole at 0602DF30 and
 * unused_polygon_quad_whole at 0602DF58 and unused_polygon_triangle_whole at 0602DF62 and
 * unused_polygon_triangle_whole at 0602DF6C and unused_polygon_triangle_whole at 0602DF94 and
 * unused_light_normal at 0602E384 and unused_light_normal at 0602E3BC and unused_light_normal at
 * 0602E3D4 and unused_light_normal at 0602E408 and unused_light_normal at 0602E420 and
 * unused_light_normal at 0602E440 and unused_light_normal at 0602E478 and unused_light_normal at
 * 0602E494 and unused_light_normal at 0602E4B4 and unused_light_normal at 0602E4DC and
 * unused_light_normal at 0602E514 and unused_light_normal at 0602E52C and unused_light_normal at
 * 0602E54C and unused_light_normal at 0602E574 and unused_light_normal at 0602E594 and
 * unused_light_normal at 0602E5BC. */
    .global unused_polygon_quad
unused_polygon_quad:
    bt unused_polygon_quad_whole
    mov r0, r1
    mova DAT_0602DEE0, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0602DEE0:
DAT_0602DEE0:
    .2byte unused_polygon_quad_whole - .L_base_0602DEE0
    .2byte .L_0602E384 - .L_base_0602DEE0
    .2byte .L_0602E3D4 - .L_base_0602DEE0
    .2byte .L_0602E420 - .L_base_0602DEE0
    .2byte .L_0602E440 - .L_base_0602DEE0
    .2byte .L_0602DF1C - .L_base_0602DEE0
    .2byte .L_0602E494 - .L_base_0602DEE0
    .2byte .L_0602E4B4 - .L_base_0602DEE0
    .2byte .L_0602E4DC - .L_base_0602DEE0
    .2byte .L_0602E52C - .L_base_0602DEE0
    .2byte .L_0602DF1C - .L_base_0602DEE0
    .2byte .L_0602E54C - .L_base_0602DEE0
    .2byte .L_0602E574 - .L_base_0602DEE0
    .2byte .L_0602E594 - .L_base_0602DEE0
    .2byte .L_0602E5BC - .L_base_0602DEE0
    .2byte .L_0602DF1C - .L_base_0602DEE0
