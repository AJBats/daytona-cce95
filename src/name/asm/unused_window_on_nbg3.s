/* unused_window_on_nbg3: CCE's 0602C8C2-0602C8D9
 * Nothing in the program leads here. */
    .global unused_window_on_nbg3
unused_window_on_nbg3:
    mov.l .L_pool_0602C990, r2
    mov.l .L_pool_0602C994, r3
    mov.w r4, @r2
    mov.w r5, @r3
    add #0x6, r2
    mov.l .L_pool_0602C9A0, r0
    mov.l .L_pool_0602C998, r1
    mov.w .L_wpool_0602C988, r3
    mov.w r6, @r1
    mov.w r7, @r2
    rts
    mov.w r3, @r0
