/* polygon_quad_whole: CCE's 06038964-0603899F
 * The same code as the name program's polygon_quad_whole.
 * Nothing in the program leads here. */
    .global polygon_quad_whole
polygon_quad_whole:
    sts.l pr, @-r15
.L_06038966:
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_06038970
    bsr unused_facing_test
    mov r15, r7
.L_06038970:
    bsr unused_quad_depth
    mov.w @(128, gbr), r0
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    bt .L_06038998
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
.L_06038998:
    lds.l @r15+, pr
    rts
    nop
    nop
