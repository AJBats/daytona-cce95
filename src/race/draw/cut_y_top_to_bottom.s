/* cut_y_top_to_bottom: CCE's 060470D6-060470EB
 * cut_top_bottom, for an edge from above to below. */
    .global cut_y_top_to_bottom
cut_y_top_to_bottom:
    sts.l pr, @-r15
    bsr cut_y_add_point
    neg r9, r3
    bsr cut_y_add_point
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x2, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
