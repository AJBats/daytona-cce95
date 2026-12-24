/* unused_polygon_quad: CCE's 06038914-0603893F
 * A four-cornered polygon by its clip result (a jump table), then its commands. */
    .global unused_polygon_quad
unused_polygon_quad:
    bt FUN_06038964
    mov r0, r1
    mova DAT_06038920, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
    .balign 4
.L_base_06038920:
DAT_06038920:
    .2byte FUN_06038964 - .L_base_06038920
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
