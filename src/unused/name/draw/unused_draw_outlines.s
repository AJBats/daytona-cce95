/* unused_draw_outlines: CCE's 060337E4-060337E9
 * Makes plain polygons outlines. The name is a guess. */
    .global unused_draw_outlines
unused_draw_outlines:
    mov.w .L_wpool_060337F0, r0
    rts
    mov.w r0, @(146, gbr)
