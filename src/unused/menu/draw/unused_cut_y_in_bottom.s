/* unused_cut_y_in_bottom: CCE's 06039E8C-06039E9D
 * cut_top_bottom, for an edge that comes in from the bottom. */
    .global unused_cut_y_in_bottom
unused_cut_y_in_bottom:
    sts.l pr, @-r15
    bsr unused_cut_y_add_point
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
