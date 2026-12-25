/* unused_draw_outlines: CCE's 0602AB08-0602AB0D
 * Makes plain polygons outlines. The name is a guess. */
    .global unused_draw_outlines
unused_draw_outlines:
    mov.w .L_wpool_0602AB14, r0
    rts
    mov.w r0, @(146, gbr)
