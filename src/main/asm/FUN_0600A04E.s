/* FUN_0600A04E: CCE's 0600A04E-0600A055
 * Nothing in the program leads here. */
    .global FUN_0600A04E
FUN_0600A04E:
    mov.l .L_pool_0600A138, r2
    mov.w @r2, r0
    rts
    extu.w r0, r0
