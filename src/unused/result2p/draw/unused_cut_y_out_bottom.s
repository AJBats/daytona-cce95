/* unused_cut_y_out_bottom: CCE's 0602C4C4-0602C4DF
 * cut_top_bottom, for an edge that leaves through the bottom. */
    .global unused_cut_y_out_bottom
unused_cut_y_out_bottom:
    sts.l pr, @-r15
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.l @(4, r10), r0
    mov.l r0, @(4, r11)
    add #0x8, r11
    bsr unused_cut_y_add_point
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x2, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
