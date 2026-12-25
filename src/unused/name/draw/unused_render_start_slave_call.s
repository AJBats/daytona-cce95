/* unused_render_start_slave_call: CCE's 06033718-06033723
 * Calls render_start_slave. */
    .global unused_render_start_slave_call
unused_render_start_slave_call:
    sts.l pr, @-r15
    bsr render_start_slave
    nop
    lds.l @r15+, pr
    rts
    nop
