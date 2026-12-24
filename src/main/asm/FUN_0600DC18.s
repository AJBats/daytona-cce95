/* FUN_0600DC18: CCE's 0600DC18-0600DC23 */
    .global FUN_0600DC18
FUN_0600DC18:
    mov.l r5, @r4
    mov #0x0, r3
    mov.l r6, @(4, r4)
    mov.l r7, @(44, r4)
    rts
    mov.l r3, @(8, r4)
