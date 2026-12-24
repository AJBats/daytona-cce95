/* unused_render_context_select: CCE's 0602D9F8-0602DA07
 * r14 and GBR = the running CPU's render context: 06057800 on the master, 06057C00 on the slave. */
    .global unused_render_context_select
unused_render_context_select:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0602DA44, r14
    bt .L_0602DA04
    mov.l .L_pool_0602DA48, r14
.L_0602DA04:
    rts
    ldc r14, gbr
