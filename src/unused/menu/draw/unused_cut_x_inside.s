/* unused_cut_x_inside: CCE's 06039F7C-06039F8F
 * cut_left_right, for an edge that stays inside: keeps its first point. */
    .global unused_cut_x_inside
unused_cut_x_inside:
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.l @(4, r10), r0
    mov.l r0, @(4, r11)
    add #0x8, r11
    mov.b @(154, gbr), r0
    add #0x1, r0
    mov.b r0, @(154, gbr)
    rts
    nop
