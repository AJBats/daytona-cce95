/* FUN_06034C4C: CCE's 06034C4C-06034C5D */
    .global FUN_06034C4C
FUN_06034C4C:
    mov.l .L_DAT_06053984_06034D58, r2
    mov.w @r2, r3
    mov.l .L_DAT_06053994_06034D5C, r0
    shll8 r3
    mov.l .L_pool_06034D50, r2
    mov.w @r0, r1
    or r1, r3
    rts
    mov.w r3, @r2
