/* cut_x_right_to_left: CCE's 06047262-06047277
 * cut_left_right, for an edge from right to left. */
    .global cut_x_right_to_left
cut_x_right_to_left:
    sts.l pr, @-r15
    bsr cut_x_add_point
    mov r8, r3
    bsr cut_x_add_point
    neg r8, r3
    mov.b @(154, gbr), r0
    add #0x2, r0
xref_06047270:
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
