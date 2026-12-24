/* FUN_06034CCA: CCE's 06034CCA-06034CDD */
    .global FUN_06034CCA
FUN_06034CCA:
    mov.l .L_DAT_06053996_06034D68, r2
    mov.l .L_DAT_0605398A_06034D64, r0
    mov.w @r2, r3
    mov.w @r0, r1
    extu.w r3, r3
    shll8 r3
    or r1, r3
    mov.l .L_pool_06034D6C, r1
    rts
    mov.w r3, @r1
