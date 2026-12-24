/* unused_render_start_master: CCE's 0602AA6C-0602AA7F
 * Resets the master's render context for a new frame: commands from 0x200, gouraud tables from
 * 0x1600, no counts. */
    .global unused_render_start_master
unused_render_start_master:
    mov.l .L_DAT_06057800_0602AAAC, r0
    ldc r0, gbr
    mov.w .L_wpool_0602AAA4, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_0602AAA6, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
