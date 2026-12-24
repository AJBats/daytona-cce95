/* FUN_0600A01A: CCE's 0600A01A-0600A02B */
    .global FUN_0600A01A
FUN_0600A01A:
    mov #0x1, r0
    mov.l .L_DAT_0601361C_0600A134, r5
    mov.l .L_pool_0600A130, r1
    mov.w @r5, r2
    mov.w @r1, r3
    or r3, r2
    mov.w r2, @r5
    bra FUN_0600A02C
    or r0, r4
