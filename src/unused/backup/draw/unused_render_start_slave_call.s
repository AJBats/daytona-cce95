/* unused_render_start_slave_call: CCE's 0602D980-0602D98B
 * Calls render_start_slave. */
    .global unused_render_start_slave_call
unused_render_start_slave_call:
    sts.l pr, @-r15
    bsr unused_render_start_slave
    nop
    lds.l @r15+, pr
    rts
    nop
