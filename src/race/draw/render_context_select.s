/* render_context_select: CCE's 06045698-060456A7
 * r14 and GBR = the running CPU's render context: 06057800 on the master, 06057C00 on the slave. */
    .global render_context_select
render_context_select:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060456E4, r14
    bt .L_060456A4
    mov.l .L_pool_060456E8, r14
.L_060456A4:
    rts
    ldc r14, gbr
