/* unused_render_context_select_call: CCE's 06033770-0603378F
 * Calls render_context_select. */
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
.L_wpool_06033780:
    .2byte 0x0200
.L_wpool_06033782:
    .2byte 0x1600
.L_wpool_06033784:
    .2byte 0x0C00
.L_wpool_06033786:
    .2byte 0x1800
    .balign 4
.L_pool_06033788:
    .4byte RENDER_MASTER
.L_pool_0603378C:
    .4byte RENDER_SLAVE
