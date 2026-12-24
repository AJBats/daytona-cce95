/* FUN_06008442: CCE's 06008442-0600845B */
    .global FUN_06008442
FUN_06008442:
    mov #0x0, r0
    mov.l .L_DAT_060133FC_060084E0, r3
    mov #0x28, r6
    mov.l .L_DAT_0601348C_060084E4, r4
    mov.l .L_pool_060084DC, r5
    mov.l .L_FUN_06008E48_060084E8, r2
    add r5, r3
    mov.b r0, @(1, r3)
    mov.l .L_DAT_060133FC_060084E0, r3
    add r3, r5
    mov.b r0, @r5
    jmp @r2
    mov r0, r5
