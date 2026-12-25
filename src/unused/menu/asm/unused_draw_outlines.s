/* unused_draw_outlines: CCE's 0603848C-06038491
 * The same code as the backup program's unused_draw_outlines.
 * Nothing in the program leads here. */
    .global unused_draw_outlines
unused_draw_outlines:
    mov.w .L_wpool_06038498, r0
    rts
    mov.w r0, @(146, gbr)
