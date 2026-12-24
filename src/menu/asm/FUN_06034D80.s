/* FUN_06034D80: CCE's 06034D80-06034D97 */
    .global FUN_06034D80
FUN_06034D80:
    mov.l .L_FUN_06057958_06034D94, r1
    mov.l .L_pool_06034D90, r2
    mov #0x0, r0
.L_06034D86:
    dt r2
    bf/s .L_06034D86
    mov.b r0, @-r1
    rts
    nop
    .balign 4
.L_pool_06034D90:
    .4byte 0x000160B4
.L_FUN_06057958_06034D94:
    .4byte FUN_06057958
