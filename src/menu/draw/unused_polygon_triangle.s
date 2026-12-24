/* unused_polygon_triangle: CCE's 06038940-06038963
 * ? */
    .global unused_polygon_triangle
unused_polygon_triangle:
    bt FUN_060389A0
    mov r0, r1
    mova DAT_0603894C, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_0603894C:
DAT_0603894C:
    .2byte FUN_060389A0 - .L_base_0603894C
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
