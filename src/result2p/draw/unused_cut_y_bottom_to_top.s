/* unused_cut_y_bottom_to_top: CCE's 0602C51A-0602C52F
 * cut_top_bottom, for an edge from below to above. */
    .global unused_cut_y_bottom_to_top
unused_cut_y_bottom_to_top:
    sts.l pr, @-r15
    bsr unused_cut_y_add_point
    mov r9, r3
    bsr unused_cut_y_add_point
    neg r9, r3
    mov.b @(153, gbr), r0
    add #0x2, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
