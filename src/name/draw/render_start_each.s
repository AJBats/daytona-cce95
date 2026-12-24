/* render_start_each: CCE's 06033724-06033747
 * Has each CPU reset its own command and gouraud counts: render_start_master and
 * render_start_slave. */
    .global render_start_each
render_start_each:
    sts.l pr, @-r15
    mov.l .L_render_start_slave_0603373C, r4
    mov.l .L_pool_06033740, r0
    jsr @r0
    nop
    mov.l .L_render_start_master_06033744, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_render_start_slave_0603373C:
    .4byte render_start_slave
.L_pool_06033740:
    .4byte main_run_on_slave
.L_render_start_master_06033744:
    .4byte render_start_master
