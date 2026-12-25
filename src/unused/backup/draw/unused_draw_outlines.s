/* unused_draw_outlines: CCE's 0602DA4C-0602DA51
 * Makes plain polygons outlines. The name is a guess. */
    .global unused_draw_outlines
unused_draw_outlines:
    mov.w .L_wpool_0602DA58, r0
    rts
    mov.w r0, @(146, gbr)
