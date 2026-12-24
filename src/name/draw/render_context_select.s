/* render_context_select: CCE's 06033790-0603379F
 * r14 and GBR = the running CPU's render context: 06057800 on the master, 06057C00 on the slave. */
    .global render_context_select
render_context_select:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060337DC, r14
    bt .L_0603379C
    mov.l .L_pool_060337E0, r14
.L_0603379C:
    rts
    ldc r14, gbr
