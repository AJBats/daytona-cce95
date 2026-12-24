/* FUN_0600738A: CCE's 0600738A-06007397 */
    .global FUN_0600738A
FUN_0600738A:
    mov #0x1, r4
    mov.l @r15, r5
    mov.l .L_FUN_06007E0E_060073A8, r0
    jsr @r0
    nop
    rte
    nop
