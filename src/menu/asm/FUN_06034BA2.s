/* FUN_06034BA2: CCE's 06034BA2-06034BB7 */
    .global FUN_06034BA2
FUN_06034BA2:
    mov.l .L_DAT_0605397E_06034BE4, r4
    mov.l .L_pool_06034BF4, r2
    mov.w @r4, r3
    mov.l .L_pool_06034BF8, r0
    mov.w r3, @r2
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_06034BFC, r1
    rts
    mov.w r3, @r1
