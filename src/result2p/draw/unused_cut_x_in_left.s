/* unused_cut_x_in_left: CCE's 0602C644-0602C655
 * cut_left_right, for an edge that comes in from the left. */
    .global unused_cut_x_in_left
unused_cut_x_in_left:
    sts.l pr, @-r15
    bsr unused_cut_x_add_point
    neg r8, r3
    mov.b @(154, gbr), r0
    add #0x1, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
