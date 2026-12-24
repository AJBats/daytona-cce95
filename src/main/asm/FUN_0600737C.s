/* FUN_0600737C: CCE's 0600737C-06007389 */
    .global FUN_0600737C
FUN_0600737C:
    mov #0x0, r4
    mov.l @r15, r5
    mov.l .L_FUN_06007E0E_060073A8, r0
    jsr @r0
    nop
    rte
    nop
