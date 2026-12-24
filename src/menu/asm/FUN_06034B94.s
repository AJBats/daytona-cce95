/* FUN_06034B94: CCE's 06034B94-06034BA1 */
    .global FUN_06034B94
FUN_06034B94:
    mov.l .L_DAT_0605397E_06034BE4, r2
    mov #0x3, r1
    mov.l .L_DAT_0605397C_06034BE0, r0
    mov #0x0, r3
    mov.w r3, @r2
    rts
    mov.b r1, @r0
