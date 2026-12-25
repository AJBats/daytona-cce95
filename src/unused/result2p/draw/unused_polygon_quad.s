/* unused_polygon_quad: CCE's 0602AF90-0602AFBB
 * A four-cornered polygon by its clip result (a jump table), then its commands. It goes on, its
 * registers still on the stack, in unused_polygon_quad_whole at 0602AFE0 and
 * unused_polygon_quad_whole at 0602AFE2 and unused_polygon_quad_whole at 0602AFEC and
 * unused_polygon_quad_whole at 0602B014 and unused_polygon_triangle_whole at 0602B01E and
 * unused_polygon_triangle_whole at 0602B028 and unused_polygon_triangle_whole at 0602B050 and
 * unused_light_normal at 0602B440 and unused_light_normal at 0602B478 and unused_light_normal at
 * 0602B490 and unused_light_normal at 0602B4C4 and unused_light_normal at 0602B4DC and
 * unused_light_normal at 0602B4FC and unused_light_normal at 0602B534 and unused_light_normal at
 * 0602B550 and unused_light_normal at 0602B570 and unused_light_normal at 0602B598 and
 * unused_light_normal at 0602B5D0 and unused_light_normal at 0602B5E8 and unused_light_normal at
 * 0602B608 and unused_light_normal at 0602B630 and unused_light_normal at 0602B650 and
 * unused_light_normal at 0602B678. */
    .global unused_polygon_quad
unused_polygon_quad:
    bt unused_polygon_quad_whole
    mov r0, r1
    mova DAT_0602AF9C, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0602AF9C:
DAT_0602AF9C:
    .2byte unused_polygon_quad_whole - .L_base_0602AF9C
    .2byte .L_0602B440 - .L_base_0602AF9C
    .2byte .L_0602B490 - .L_base_0602AF9C
    .2byte .L_0602B4DC - .L_base_0602AF9C
    .2byte .L_0602B4FC - .L_base_0602AF9C
    .2byte .L_0602AFD8 - .L_base_0602AF9C
    .2byte .L_0602B550 - .L_base_0602AF9C
    .2byte .L_0602B570 - .L_base_0602AF9C
    .2byte .L_0602B598 - .L_base_0602AF9C
    .2byte .L_0602B5E8 - .L_base_0602AF9C
    .2byte .L_0602AFD8 - .L_base_0602AF9C
    .2byte .L_0602B608 - .L_base_0602AF9C
    .2byte .L_0602B630 - .L_base_0602AF9C
    .2byte .L_0602B650 - .L_base_0602AF9C
    .2byte .L_0602B678 - .L_base_0602AF9C
    .2byte .L_0602AFD8 - .L_base_0602AF9C
