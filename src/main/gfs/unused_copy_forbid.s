/* unused_copy_forbid: CCE's 0600D430-0600D435
 * Doesn't. */
    .global unused_copy_forbid
unused_copy_forbid:
    mov #0x0, r2
    rts
    mov.l r2, @(48, r4)
