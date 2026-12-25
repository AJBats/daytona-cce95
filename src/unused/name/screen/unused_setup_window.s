/* unused_setup_window: CCE's 0602C880-0602C897
 * Sets window 0 and lets it cut the layers (WCTLA). */
    .global unused_setup_window
unused_setup_window:
    mov.l .L_pool_0602C990, r3
    mov.w r4, @r3
    mov.l .L_pool_0602C994, r2
    add #0x6, r3
    mov.l .L_pool_0602C99C, r0
    mov.w r5, @r2
    mov.l .L_pool_0602C998, r1
    mov #0x3, r2
    mov.w r6, @r1
    mov.w r7, @r3
    rts
    mov.w r2, @r0
