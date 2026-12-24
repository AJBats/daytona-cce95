/* unused_cut_x_out_right: CCE's 0602C628-0602C643
 * cut_left_right, for an edge that leaves through the right. */
    .global unused_cut_x_out_right
unused_cut_x_out_right:
    sts.l pr, @-r15
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.l @(4, r10), r0
    mov.l r0, @(4, r11)
    add #0x8, r11
    bsr unused_cut_x_add_point
    mov r8, r3
    mov.b @(154, gbr), r0
    add #0x2, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
