/* polygon_triangle_whole: CCE's 06033CF8-06033D33
 * The same for a triangle. Not a function: a piece of unused_polygon_triangle. */
    .global polygon_triangle_whole
polygon_triangle_whole:
    sts.l pr, @-r15
.L_06033CFA:
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_06033D04
    bsr facing_test
    mov r15, r7
.L_06033D04:
    bsr triangle_depth
    mov.w @(128, gbr), r0
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    bt .L_06033D2C
    mov r4, r0
    mov.l r0, @(156, gbr)
    bsr fill_command
    mov.w @(136, gbr), r0
    bsr triangle_to_screen
    mov.w @(128, gbr), r0
    mov.l @(156, gbr), r0
    mov r0, r4
    bsr bucket_add
    mov.w @(136, gbr), r0
    mov.b @(155, gbr), r0
    mov r0, r1
    mov.w @(136, gbr), r0
    add r1, r0
    mov.w r0, @(136, gbr)
.L_06033D2C:
    lds.l @r15+, pr
    rts
    nop
    nop
