/* unused_render_context_select_call: CCE's 06045678-06045697
 * Calls render_context_select. Nothing calls it. */
    .global unused_render_context_select_call
unused_render_context_select_call:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr render_context_select
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    rts
    nop
.L_wpool_06045688:
    .2byte 0x0200
.L_wpool_0604568A:
    .2byte 0x1600
.L_wpool_0604568C:
    .2byte 0x0C00
.L_wpool_0604568E:
    .2byte 0x1800
    .balign 4
.L_pool_06045690:
    .4byte RENDER_MASTER
.L_pool_06045694:
    .4byte RENDER_SLAVE
