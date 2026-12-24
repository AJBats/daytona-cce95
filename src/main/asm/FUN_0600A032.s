/* FUN_0600A032: CCE's 0600A032-0600A043 */
    .global FUN_0600A032
FUN_0600A032:
    sts.l pr, @-r15
    mov.w .L_wpool_0600A128, r4
    bsr FUN_0600A02C
    nop
    mov.w .L_wpool_0600A128, r2
    mov.l .L_DAT_0601361C_0600A134, r3
    lds.l @r15+, pr
    rts
    mov.w r2, @r3
