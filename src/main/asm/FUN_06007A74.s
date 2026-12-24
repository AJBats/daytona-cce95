/* FUN_06007A74: CCE's 06007A74-06007A97 */
    .global FUN_06007A74
FUN_06007A74:
    mov.l .L_DAT_06013367_06007AE0, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007A94
    mov.l .L_DAT_06013368_06007AE4, r0
    mov #0xF, r2
    mov.l .L_DAT_06013364_06007AE8, r3
    mov #0x0, r1
    mov.b r1, @r0
    mov.b r4, @r3
    mov.l .L_DAT_06013365_06007AEC, r1
    mov.b r2, @r1
    mov.l .L_FUN_06007B2E_06007AF0, r4
    mov.l .L_FUN_06013B78_06007AF4, r2
    jmp @r2
    nop
.L_06007A94:
    rts
    nop
