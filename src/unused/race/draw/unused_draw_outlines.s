/* unused_draw_outlines: CCE's 060456EC-060456F1
 * Makes plain polygons outlines. Nothing calls it. The name is a guess. */
    .global unused_draw_outlines
unused_draw_outlines:
    mov.w .L_wpool_060456F8, r0
    rts
    mov.w r0, @(146, gbr)
