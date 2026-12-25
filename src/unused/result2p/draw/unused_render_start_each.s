/* unused_render_start_each: CCE's 0602AA48-0602AA6B
 * Has each CPU reset its own command and gouraud counts: render_start_master and
 * render_start_slave. */
    .global unused_render_start_each
unused_render_start_each:
    sts.l pr, @-r15
    mov.l .L_unused_render_start_slave_0602AA60, r4
    mov.l .L_pool_0602AA64, r0
    jsr @r0
    nop
    mov.l .L_unused_render_start_master_0602AA68, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_unused_render_start_slave_0602AA60:
    .4byte unused_render_start_slave
.L_pool_0602AA64:
    .4byte main_run_on_slave
.L_unused_render_start_master_0602AA68:
    .4byte unused_render_start_master
