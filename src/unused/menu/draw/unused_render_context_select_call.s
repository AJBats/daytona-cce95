/* unused_render_context_select_call: CCE's 06038418-06038437
 * Calls render_context_select. Nothing calls it. */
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
.L_wpool_06038428:
    .2byte 0x0200
.L_wpool_0603842A:
    .2byte 0x1600
.L_wpool_0603842C:
    .2byte 0x0C00
.L_wpool_0603842E:
    .2byte 0x1800
    .balign 4
.L_DAT_06057800_06038430:
    .4byte DAT_06057800
.L_FUN_06057C00_06038434:
    .4byte FUN_06057C00
