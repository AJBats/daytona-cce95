/* unused_display_off: CCE's 060062CC-060062D7
 * Turns the VDP2's picture off. */
    .global unused_display_off
unused_display_off:
    mov.l .L_pool_060062E8, r4
    mov.w .L_wpool_060062E0, r3
    mov.w @r4, r2
    and r3, r2
    rts
    mov.w r2, @r4
