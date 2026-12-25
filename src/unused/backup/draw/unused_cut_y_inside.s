/* unused_cut_y_inside: CCE's 0602F3D8-0602F3EB
 * cut_top_bottom, for an edge that stays inside: keeps its first point. */
    .global unused_cut_y_inside
unused_cut_y_inside:
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.l @(4, r10), r0
    mov.l r0, @(4, r11)
    add #0x8, r11
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    rts
    nop
