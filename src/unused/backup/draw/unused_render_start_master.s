/* unused_render_start_master: CCE's 0602D9B0-0602D9C3
 * Resets the master's render context for a new frame: commands from 0x200, gouraud tables from
 * 0x1600, no counts. */
    .global unused_render_start_master
unused_render_start_master:
    mov.l .L_pool_0602D9F0, r0
    ldc r0, gbr
    mov.w .L_wpool_0602D9E8, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_0602D9EA, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
