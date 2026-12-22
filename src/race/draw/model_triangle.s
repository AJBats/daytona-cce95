/* model_triangle: CCE's 06045A7E-06045ABF
 * model_quad for a polygon of three corners. */
    .global model_triangle
model_triangle:
    sts.l pr, @-r15
    bsr load_triangle_corners
    mov.l @(28, r14), r1
    mov.l @(4, r10), r0
    mov.l @(4, r11), r1
    or r1, r0
    mov.l @(4, r12), r1
    or r1, r0
    tst #0x2, r0
    bf .L_06045ABA
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_06045A9C
    bsr facing_test
    mov r15, r7
.L_06045A9C:
    bsr fill_command
    mov.w @(136, gbr), r0
    bsr store_corners
    mov.b @(128, gbr), r0
    bsr triangle_depth
    mov.w @(128, gbr), r0
    /* == Ultimate: vdp1x == */
    mov #4, r0
    mov.b r0, @(155, gbr)
    mov r4, r0
    bra vdp1x_face_tail
    mov.l r0, @(156, gbr)
    lds.l @r15+, pr
    add #0x4, r0
    rts
    mov.w r0, @(136, gbr)
.L_06045ABA:
    lds.l @r15+, pr
    rts
    nop
