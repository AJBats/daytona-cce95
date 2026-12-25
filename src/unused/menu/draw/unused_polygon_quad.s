/* unused_polygon_quad: CCE's 06038914-0603893F
 * A four-cornered polygon by its clip result (a jump table), then its commands. It goes on, its
 * registers still on the stack, in polygon_quad_whole at 06038964 and polygon_quad_whole at 06038966 and
 * polygon_quad_whole at 06038970 and polygon_quad_whole at 06038998 and polygon_triangle_whole at 060389A2 and
 * polygon_triangle_whole at 060389AC and polygon_triangle_whole at 060389D4 and unused_light_normal at 06038DC4 and
 * unused_light_normal at 06038DFC and unused_light_normal at 06038E14 and unused_light_normal at
 * 06038E48 and unused_light_normal at 06038E60 and unused_light_normal at 06038E80 and
 * unused_light_normal at 06038EB8 and unused_light_normal at 06038ED4 and unused_light_normal at
 * 06038EF4 and unused_light_normal at 06038F1C and unused_light_normal at 06038F54 and
 * unused_light_normal at 06038F6C and unused_light_normal at 06038F8C and unused_light_normal at
 * 06038FB4 and unused_light_normal at 06038FD4 and unused_light_normal at 06038FFC. */
    .global unused_polygon_quad
unused_polygon_quad:
    bt polygon_quad_whole
    mov r0, r1
    mova DAT_06038920, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_06038920:
DAT_06038920:
    .2byte polygon_quad_whole - .L_base_06038920
    .2byte .L_06038DC4 - .L_base_06038920
    .2byte .L_06038E14 - .L_base_06038920
    .2byte .L_06038E60 - .L_base_06038920
    .2byte .L_06038E80 - .L_base_06038920
    .2byte .L_0603895C - .L_base_06038920
    .2byte .L_06038ED4 - .L_base_06038920
    .2byte .L_06038EF4 - .L_base_06038920
    .2byte .L_06038F1C - .L_base_06038920
    .2byte .L_06038F6C - .L_base_06038920
    .2byte .L_0603895C - .L_base_06038920
    .2byte .L_06038F8C - .L_base_06038920
    .2byte .L_06038FB4 - .L_base_06038920
    .2byte .L_06038FD4 - .L_base_06038920
    .2byte .L_06038FFC - .L_base_06038920
    .2byte .L_0603895C - .L_base_06038920
