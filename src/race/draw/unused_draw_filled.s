/* unused_draw_filled: CCE's 060456F2-060456FB
 * Makes plain polygons filled again. Nothing calls it. The name is a guess. */
    .global unused_draw_filled
unused_draw_filled:
    mov.w .L_wpool_060456FA, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_060456F8:
    .2byte 0x1005
.L_wpool_060456FA:
    .2byte 0x1004
