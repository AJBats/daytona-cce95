/* cut_y_in_bottom: CCE's 060351E4-060351F5
 * cut_top_bottom, for an edge that comes in from the bottom. */
    .global cut_y_in_bottom
cut_y_in_bottom:
    sts.l pr, @-r15
    bsr cut_y_add_point
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
