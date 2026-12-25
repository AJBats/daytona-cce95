/* unused_cut_x_left_to_right: CCE's 06039FDA-06039FEF
 * cut_left_right, for an edge from left to right. */
    .global unused_cut_x_left_to_right
unused_cut_x_left_to_right:
    sts.l pr, @-r15
    bsr unused_cut_x_add_point
    neg r8, r3
    bsr unused_cut_x_add_point
    mov r8, r3
    mov.b @(154, gbr), r0
    add #0x2, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
