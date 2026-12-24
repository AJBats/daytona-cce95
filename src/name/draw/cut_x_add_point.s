/* cut_x_add_point: CCE's 06035374-06035385
 * Adds the point where an edge crosses the line r3 across to the cut polygon. */
    .global cut_x_add_point
cut_x_add_point:
    sts.l pr, @-r15
    mov.l @(0, r10), r1
    bsr cut_x_point
    mov.l @(8, r10), r2
    mov.l r3, @(0, r11)
    add #0x8, r11
    lds.l @r15+, pr
    rts
    nop
