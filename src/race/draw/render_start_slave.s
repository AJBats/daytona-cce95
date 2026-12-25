/* render_start_slave: CCE's 06045664-06045677
 * Resets the slave's render context for a new frame: commands from 0xC00, gouraud tables from
 * 0x1800, no counts. */
    .global render_start_slave
render_start_slave:
    mov.l .L_pool_06045694, r0
    ldc r0, gbr
    mov.w .L_wpool_0604568C, r0
    mov.w r0, @(136, gbr)
    mov.w .L_wpool_0604568E, r0
    mov.w r0, @(144, gbr)
    mov #0x0, r0
    mov.l r0, @(132, gbr)
    rts
    mov.l r0, @(168, gbr)
.L_wpool_06045688:
    .2byte 0x0200
.L_wpool_0604568A:
    .2byte 0x1600
.L_wpool_0604568C:
    .2byte 0x0C00
.L_wpool_0604568E:
    .2byte 0x1800
    .balign 4
.L_pool_06045690:
    .4byte RENDER_MASTER
.L_pool_06045694:
    .4byte RENDER_SLAVE
