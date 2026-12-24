/* FUN_060080FA: CCE's 060080FA-0600812B */
    .global FUN_060080FA
FUN_060080FA:
    mov #0x0, r2
    sts.l pr, @-r15
    mov #0x1, r0
    mov.l .L_pool_060081D0, r4
    mov.l .L_DAT_060133FC_060081D4, r3
    add r4, r3
    mov.b r2, @r3
    mov.l .L_DAT_060133FC_060081D4, r3
    add r3, r4
    mov.b r0, @(1, r4)
    mov.l .L_FUN_06008098_060081D8, r4
    mov.l .L_FUN_06007500_060081DC, r2
    jsr @r2
    nop
    mov.w .L_wpool_060081B2, r6
    mov.l .L_DAT_060134B4_060081E0, r4
    mov.l .L_FUN_06008E48_060081E4, r3
    jsr @r3
    mov #0x0, r5
    mov.l .L_DAT_0601348C_060081E8, r4
    mov #0x28, r6
    mov.l .L_FUN_06008E48_060081E4, r2
    mov #0x0, r5
    jmp @r2
    lds.l @r15+, pr
