/* render_start_each: CCE's 0604562C-0604564F
 * Has each CPU reset its own command and gouraud counts: render_start_master and
 * render_start_slave. */
    .global render_start_each
render_start_each:
    sts.l pr, @-r15
    mov.l .L_render_start_slave_06045644, r4
    mov.l .L_pool_06045648, r0
    jsr @r0
    nop
    mov.l .L_render_start_master_0604564C, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06045642:
    .2byte 0x0000
    .balign 4
.L_render_start_slave_06045644:
    .4byte render_start_slave
.L_pool_06045648:
    .4byte main_run_on_slave
.L_render_start_master_0604564C:
    .4byte render_start_master
