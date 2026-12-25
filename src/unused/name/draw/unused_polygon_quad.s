/* unused_polygon_quad: CCE's 06033C6C-06033C97
 * A four-cornered polygon by its clip result (a jump table), then its commands. It goes on, its
 * registers still on the stack, in polygon_quad_whole at 06033CBC and polygon_quad_whole at
 * 06033CBE and polygon_quad_whole at 06033CC8 and polygon_quad_whole at 06033CF0 and
 * polygon_triangle_whole at 06033CFA and polygon_triangle_whole at 06033D04 and
 * polygon_triangle_whole at 06033D2C and light_normal at 0603411C and light_normal at 06034154 and
 * light_normal at 0603416C and light_normal at 060341A0 and light_normal at 060341B8 and
 * light_normal at 060341D8 and light_normal at 06034210 and light_normal at 0603422C and
 * light_normal at 0603424C and light_normal at 06034274 and light_normal at 060342AC and
 * light_normal at 060342C4 and light_normal at 060342E4 and light_normal at 0603430C and
 * light_normal at 0603432C and light_normal at 06034354. */
    .global unused_polygon_quad
unused_polygon_quad:
    bt polygon_quad_whole
    mov r0, r1
    mova DAT_06033C78, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_06033C78:
DAT_06033C78:
    .2byte polygon_quad_whole - .L_base_06033C78
    .2byte .L_0603411C - .L_base_06033C78
    .2byte .L_0603416C - .L_base_06033C78
    .2byte .L_060341B8 - .L_base_06033C78
    .2byte .L_060341D8 - .L_base_06033C78
    .2byte .L_06033CB4 - .L_base_06033C78
    .2byte .L_0603422C - .L_base_06033C78
    .2byte .L_0603424C - .L_base_06033C78
    .2byte .L_06034274 - .L_base_06033C78
    .2byte .L_060342C4 - .L_base_06033C78
    .2byte .L_06033CB4 - .L_base_06033C78
    .2byte .L_060342E4 - .L_base_06033C78
    .2byte .L_0603430C - .L_base_06033C78
    .2byte .L_0603432C - .L_base_06033C78
    .2byte .L_06034354 - .L_base_06033C78
    .2byte .L_06033CB4 - .L_base_06033C78
