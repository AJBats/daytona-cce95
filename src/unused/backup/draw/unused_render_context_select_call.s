/* unused_render_context_select_call: CCE's 0602D9D8-0602D9F7
 * Calls render_context_select. */
    .global unused_render_context_select_call
unused_render_context_select_call:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr unused_render_context_select
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    rts
    nop
.L_wpool_0602D9E8:
    .2byte 0x0200
.L_wpool_0602D9EA:
    .2byte 0x1600
.L_wpool_0602D9EC:
    .2byte 0x0C00
.L_wpool_0602D9EE:
    .2byte 0x1800
    .balign 4
.L_pool_0602D9F0:
    .4byte RENDER_MASTER
.L_pool_0602D9F4:
    .4byte RENDER_SLAVE
