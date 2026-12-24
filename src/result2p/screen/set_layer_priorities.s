/* set_layer_priorities: CCE's 06029338-06029345
 * Writes the layers' priorities (PRINA, PRINB). */
    .global set_layer_priorities
set_layer_priorities:
    mov.w .L_wpool_06029388, r3
    mov.l .L_pool_06029394, r2
    mov.w .L_wpool_0602938A, r1
    mov.w r3, @r2
    mov.l .L_pool_06029398, r0
    rts
    mov.w r1, @r0
