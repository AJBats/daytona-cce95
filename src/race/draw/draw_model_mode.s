/* draw_model_mode: CCE's 060457A8-060457B7
 * draw_model with r6 as extra bits for each polygon's VDP1 draw mode. */
    .global draw_model_mode
draw_model_mode:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr draw_model_begin
    mov.l r6, @-r15
    mov.l @r15+, r0
    bra FUN_060457E4
    mov.w r0, @(148, gbr)
