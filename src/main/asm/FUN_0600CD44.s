/* FUN_0600CD44: CCE's 0600CD44-0600CD61 */
    .global FUN_0600CD44
FUN_0600CD44:
    mov.l r5, @r4
    mov r5, r6
    mov.l .L_DAT_06013620_0600CDD4, r2
    add #0xC, r6
    mov.w .L_wpool_0600CDCC, r1
    mov.l @r2, r3
    add r3, r1
    mov #-0x1, r3
    mov.l r1, @(4, r4)
    mov.l r3, @(8, r4)
    mov.l @(20, r6), r1
    mov #0x0, r3
    mov.l r1, @(16, r4)
    rts
    mov.l r3, @(12, r4)
