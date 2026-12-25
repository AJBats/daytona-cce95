/* unused_render_start_each: CCE's 060383CC-060383EF
 * Has each CPU reset its own command and gouraud counts: render_start_master and
 * render_start_slave. */
    .global unused_render_start_each
unused_render_start_each:
    sts.l pr, @-r15
    mov.l .L_unused_render_start_slave_060383E4, r4
    mov.l .L_pool_060383E8, r0
    jsr @r0
    nop
    mov.l .L_unused_render_start_master_060383EC, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_unused_render_start_slave_060383E4:
    .4byte unused_render_start_slave
.L_pool_060383E8:
    .4byte main_run_on_slave
.L_unused_render_start_master_060383EC:
    .4byte unused_render_start_master
