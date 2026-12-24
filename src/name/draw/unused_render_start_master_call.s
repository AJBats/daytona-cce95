/* unused_render_start_master_call: CCE's 0603370C-06033717
 * Calls render_start_master. */
    .global unused_render_start_master_call
unused_render_start_master_call:
    sts.l pr, @-r15
    bsr render_start_master
    nop
    lds.l @r15+, pr
    rts
    nop
