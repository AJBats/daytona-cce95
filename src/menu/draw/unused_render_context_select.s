/* unused_render_context_select: CCE's 06038438-06038447
 * r14 and GBR = the running CPU's render context: 06057800 on the master, 06057C00 on the slave. */
    .global unused_render_context_select
unused_render_context_select:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_06057800_06038484, r14
    bt .L_06038444
    mov.l .L_FUN_06057C00_06038488, r14
.L_06038444:
    rts
    ldc r14, gbr
