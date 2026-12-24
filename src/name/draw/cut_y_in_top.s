/* cut_y_in_top: CCE's 060351BC-060351CD
 * cut_top_bottom, for an edge that comes in from the top. */
    .global cut_y_in_top
cut_y_in_top:
    sts.l pr, @-r15
    bsr cut_y_add_point
    neg r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
