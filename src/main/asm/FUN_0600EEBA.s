/* FUN_0600EEBA: CCE's 0600EEBA-0600EF05 */
    .global FUN_0600EEBA
FUN_0600EEBA:
    sts.l pr, @-r15
    mov.w .L_wpool_0600EF36, r3
    add #-0x4, r15
    cmp/eq r3, r4
    bt .L_0600EED8
    mov.l .L_DAT_060136EC_0600EF4C, r2
    mov.l @r2, r0
    add #0x18, r0
    mov.b @(r0, r4), r0
    cmp/eq #0x1, r0
    bt .L_0600EED8
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x7, r0
.L_0600EED8:
    mov.l .L_DAT_060136EC_0600EF4C, r7
    mov.l @r7, r6
    mov.l @(56, r6), r3
    cmp/eq r5, r3
    bt .L_0600EEEA
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x9, r0
.L_0600EEEA:
    mov #0x1, r3
    mov.w .L_wpool_0600EF38, r0
    mov.l r3, @(r0, r6)
    mov.l @r7, r2
    add #0x4, r0
    mov.l r4, @(r0, r2)
    mov r15, r4
    bsr FUN_0600F848
    nop
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
