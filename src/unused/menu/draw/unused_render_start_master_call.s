/* unused_render_start_master_call: CCE's 060383B4-060383BF
 * Calls render_start_master. Nothing calls it. */
    .global unused_render_start_master_call
unused_render_start_master_call:
    sts.l pr, @-r15
    bsr unused_render_start_master
    nop
    lds.l @r15+, pr
    rts
    nop
