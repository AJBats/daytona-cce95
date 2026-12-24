/* unused_render_start_slave_call: CCE's 060383C0-060383CB
 * Calls render_start_slave. Nothing calls it. */
    .global unused_render_start_slave_call
unused_render_start_slave_call:
    sts.l pr, @-r15
    bsr unused_render_start_slave
    nop
    lds.l @r15+, pr
    rts
    nop
