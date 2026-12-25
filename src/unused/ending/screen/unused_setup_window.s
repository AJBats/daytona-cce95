/* unused_setup_window: CCE's 060283EC-06028403
 * Sets window 0 and lets it cut the layers (WCTLA). */
    .global unused_setup_window
unused_setup_window:
    mov.l .L_pool_0602843C, r2
    mov.w r4, @r2
    mov.l .L_pool_06028440, r3
    add #0x6, r2
    mov.l .L_pool_06028448, r0
    mov.w r5, @r3
    mov.l .L_pool_06028444, r1
    mov #0x3, r3
    mov.w r6, @r1
    mov.w r7, @r2
    rts
    mov.w r3, @r0
