/* unused_polygon_triangle: CCE's 06038940-06038963
 * ? It goes on, its registers still on the stack, in polygon_triangle_whole at 060389A2 and polygon_triangle_whole at
 * 060389AC and polygon_triangle_whole at 060389D4 and unused_light_normal at 06039024 and unused_light_normal
 * at 06039048 and unused_light_normal at 06039070 and unused_light_normal at 06039098 and
 * unused_light_normal at 060390BC and unused_light_normal at 060390E4. */
    .global unused_polygon_triangle
unused_polygon_triangle:
    bt polygon_triangle_whole
    mov r0, r1
    mova DAT_0603894C, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0603894C:
DAT_0603894C:
    .2byte polygon_triangle_whole - .L_base_0603894C
    .2byte .L_06039024 - .L_base_0603894C
    .2byte .L_06039048 - .L_base_0603894C
    .2byte .L_06039070 - .L_base_0603894C
    .2byte .L_06039098 - .L_base_0603894C
    .2byte .L_060390BC - .L_base_0603894C
    .2byte .L_060390E4 - .L_base_0603894C
    .2byte .L_0603895C - .L_base_0603894C
.L_0603895C:
    lds.l @r15+, pr
    rts
    nop
    nop
