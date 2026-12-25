/* render_start_slave: CCE's 0603375C-0603376F
 * Resets the slave's render context for a new frame: commands from 0xC00, gouraud tables from
 * 0x1800, no counts. */
    .global render_start_slave
render_start_slave:
    mov.l .L_pool_0603378C, r0
    ldc r0, gbr
    mov.w .L_wpool_06033784, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_06033786, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
.L_wpool_06033780:
    .2byte 0x0200
.L_wpool_06033782:
    .2byte 0x1600
.L_wpool_06033784:
    .2byte 0x0C00
.L_wpool_06033786:
    .2byte 0x1800
    .balign 4
.L_pool_06033788:
    .4byte RENDER_MASTER
.L_pool_0603378C:
    .4byte RENDER_SLAVE
