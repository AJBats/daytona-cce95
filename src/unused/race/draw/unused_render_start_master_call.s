/* unused_render_start_master_call: CCE's 06045614-0604561F
 * Calls render_start_master. Nothing calls it. */
    .global unused_render_start_master_call
unused_render_start_master_call:
    sts.l pr, @-r15
    bsr render_start_master
    nop
    lds.l @r15+, pr
    rts
    nop
