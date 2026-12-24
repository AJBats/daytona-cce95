/* FUN_06007398: CCE's 06007398-060073AB */
    .global FUN_06007398
FUN_06007398:
    mov #0x2, r4
    mov.l @r15, r5
    mov.l .L_FUN_06007E0E_060073A8, r0
    jsr @r0
    nop
    rte
    nop
    .2byte 0x0000
    .balign 4
.L_FUN_06007E0E_060073A8:
    .4byte FUN_06007E0E
