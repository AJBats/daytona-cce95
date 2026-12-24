/* FUN_06034B86: CCE's 06034B86-06034B93 */
    .global FUN_06034B86
FUN_06034B86:
    mov #0x1, r1
    mov.l .L_DAT_0605397C_06034BE0, r0
    mov.w .L_wpool_06034BDA, r3
    mov.l .L_DAT_0605397E_06034BE4, r2
    mov.w r3, @r2
    rts
    mov.b r1, @r0
