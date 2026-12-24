/* FUN_0600EFCC: CCE's 0600EFCC-0600F01D */
    .global FUN_0600EFCC
FUN_0600EFCC:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_060136EC_0600F094, r7
    mov.l @r7, r1
    mov.w .L_wpool_0600F082, r0
    mov.l @(r0, r1), r0
    tst r0, r0
    bt .L_0600EFE4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0600EFE4:
    mov.l @(52, r1), r0
    cmp/eq #-0x1, r0
    bt .L_0600EFF2
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x5, r0
.L_0600EFF2:
    mov #0x1, r3
    mov.w .L_wpool_0600F082, r0
    mov.l r4, @(52, r1)
    mov.l @r7, r2
    mov.l r3, @(r0, r2)
    mov.l @r7, r2
    add #0x4, r0
    mov.l r4, @(r0, r2)
    add #0x4, r0
    mov.l @r7, r3
    mov r15, r4
    mov.l r5, @(r0, r3)
    add #0x4, r0
    mov.l @r7, r3
    mov.l r6, @(r0, r3)
    bsr FUN_0600F9FE
    nop
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
