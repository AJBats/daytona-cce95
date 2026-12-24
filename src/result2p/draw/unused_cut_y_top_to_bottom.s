/* unused_cut_y_top_to_bottom: CCE's 0602C4F2-0602C507
 * cut_top_bottom, for an edge from above to below. */
    .global unused_cut_y_top_to_bottom
unused_cut_y_top_to_bottom:
    sts.l pr, @-r15
    bsr unused_cut_y_add_point
    neg r9, r3
    bsr unused_cut_y_add_point
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x2, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
