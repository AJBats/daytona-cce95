/* unused_polygon_quad_whole: CCE's 0602AFE0-0602B01B
 * polygon_quad where no corner is nearer than the near plane: its facing, depth, command and place
 * in the list. */
    .global unused_polygon_quad_whole
unused_polygon_quad_whole:
    sts.l pr, @-r15
.L_0602AFE2:
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_0602AFEC
    bsr unused_facing_test
    mov r15, r7
.L_0602AFEC:
    bsr unused_quad_depth
    mov.w @(128, gbr), r0
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    bt .L_0602B014
    mov r4, r0
    mov.l r0, @(156, gbr)
    bsr unused_fill_command
    mov.w @(136, gbr), r0
    bsr unused_quad_to_screen
    mov.w @(128, gbr), r0
    mov.l @(156, gbr), r0
    mov r0, r4
    bsr unused_bucket_add
    mov.w @(136, gbr), r0
    mov.b @(155, gbr), r0
    mov r0, r1
    mov.w @(136, gbr), r0
    add r1, r0
    mov.w r0, @(136, gbr)
.L_0602B014:
    lds.l @r15+, pr
    rts
    nop
    nop
