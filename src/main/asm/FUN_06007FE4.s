/* FUN_06007FE4: CCE's 06007FE4-06007FED */
    .global FUN_06007FE4
FUN_06007FE4:
    mov.l .L_pool_06008060, r0
    mov.l @r0, r1
    mov.l .L_DAT_06013374_06008064, r4
    jmp @r1
    mov #0x0, r5
