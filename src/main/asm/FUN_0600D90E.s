/* FUN_0600D90E: CCE's 0600D90E-0600D93D */
    .global FUN_0600D90E
FUN_0600D90E:
    sts.l pr, @-r15
    mov.l .L_FUN_06010354_0600D9F8, r3
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    nop
    tst r0, r0
    bf .L_0600D926
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600D926:
    mov.l .L_DAT_060136D4_0600D9F4, r6
    mov.l .L_DAT_060136D4_0600D9F4, r5
    mov.l @(4, r6), r6
    mov.l @(8, r5), r5
    mov.l .L_DAT_060136D4_0600D9F4, r4
    bsr FUN_0600DB70
    mov.l @r4, r4
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
