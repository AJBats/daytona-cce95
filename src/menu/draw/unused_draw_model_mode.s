/* unused_draw_model_mode: CCE's 06038548-06038557
 * draw_model with r6 as extra bits for each polygon's VDP1 draw mode. */
    .global unused_draw_model_mode
unused_draw_model_mode:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr unused_draw_model_begin
    mov.l r6, @-r15
    mov.l @r15+, r0
    bra .L_06038584
    mov.w r0, @(148, gbr)
