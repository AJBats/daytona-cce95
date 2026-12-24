/* unused_render_context_select_call: CCE's 0602AA94-0602AAB3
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
.L_wpool_0602AAA4:
    .2byte 0x0200
.L_wpool_0602AAA6:
    .2byte 0x1600
.L_wpool_0602AAA8:
    .2byte 0x0C00
.L_wpool_0602AAAA:
    .2byte 0x1800
    .balign 4
.L_DAT_06057800_0602AAAC:
    .4byte DAT_06057800
.L_DAT_06057C00_0602AAB0:
    .4byte DAT_06057C00
