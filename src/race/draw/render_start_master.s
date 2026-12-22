/* render_start_master: CCE's 06045650-06045663
 * Resets the master's render context for a new frame: commands from 0x200, gouraud tables from
 * 0x1600, no counts. */
    .global render_start_master
render_start_master:
    mov.l .L_pool_06045690, r0
    ldc r0, gbr
    mov.w .L_wpool_06045688, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_0604568A, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
