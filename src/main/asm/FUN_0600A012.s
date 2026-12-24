/* FUN_0600A012: CCE's 0600A012-0600A019 */
    .global FUN_0600A012
FUN_0600A012:
    mov.l .L_pool_0600A130, r3
    mov.w @r3, r0
    rts
    extu.w r0, r0
