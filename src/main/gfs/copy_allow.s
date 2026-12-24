/* copy_allow: CCE's 0600D42A-0600D42F
 * Lets it copy. */
    .global copy_allow
copy_allow:
    mov #0x1, r3
    rts
    mov.l r3, @(48, r4)
