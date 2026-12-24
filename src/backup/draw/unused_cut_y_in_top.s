/* unused_cut_y_in_top: CCE's 0602F424-0602F435
 * cut_top_bottom, for an edge that comes in from the top. */
    .global unused_cut_y_in_top
unused_cut_y_in_top:
    sts.l pr, @-r15
    bsr unused_cut_y_add_point
    neg r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
