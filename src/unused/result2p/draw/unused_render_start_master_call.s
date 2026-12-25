/* unused_render_start_master_call: CCE's 0602AA30-0602AA3B
 * Calls render_start_master. */
    .global unused_render_start_master_call
unused_render_start_master_call:
    sts.l pr, @-r15
    bsr unused_render_start_master
    nop
    lds.l @r15+, pr
    rts
    nop
