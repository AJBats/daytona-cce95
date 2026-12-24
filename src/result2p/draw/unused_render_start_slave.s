/* unused_render_start_slave: CCE's 0602AA80-0602AA93
 * Resets the slave's render context for a new frame: commands from 0xC00, gouraud tables from
 * 0x1800, no counts. */
    .global unused_render_start_slave
unused_render_start_slave:
    mov.l .L_DAT_06057C00_0602AAB0, r0
    ldc r0, gbr
    mov.w .L_wpool_0602AAA8, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_0602AAAA, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
