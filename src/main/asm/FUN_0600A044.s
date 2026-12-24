/* FUN_0600A044: CCE's 0600A044-0600A04D */
    .global FUN_0600A044
FUN_0600A044:
    mov.l .L_DAT_0601361C_0600A134, r5
    mov.w @r5, r3
    or r4, r3
    rts
    mov.w r3, @r5
