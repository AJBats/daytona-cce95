/* FUN_0603484E: CCE's 0603484E-060348AB */
    .global FUN_0603484E
FUN_0603484E:
    exts.b r4, r4
    mov.l .L_pool_060348A8, r2
    mov r4, r3
    shll r4
    add r3, r4
    shll8 r4
    shll2 r4
    shll2 r4
    add r2, r4
    mov.l @r4, r0
    tst r0, r0
    bt .L_0603486A
    rts
    mov #0x1, r0
.L_0603486A:
    mov #0x0, r0
    rts
    nop
.L_wpool_06034870:
    .2byte 0x00E0
    .2byte 0xFFFF
    .balign 4
.L_FUN_06028B80_06034874:
    .4byte FUN_06028B80
.L_pool_06034878:
    .4byte 0x25E60000
.L_pool_0603487C:
    .4byte 0x25E62000
.L_pool_06034880:
    .4byte 0x25E68000
.L_FUN_06028B02_06034884:
    .4byte FUN_06028B02
.L_pool_06034888:
    .4byte 0x25E6A000
.L_DAT_060427ED_0603488C:
    .4byte DAT_060427ED
.L_pool_06034890:
    .4byte 0x25E00000
.L_pool_06034894:
    .4byte 0x002705F4
.L_FUN_0602991C_06034898:
    .4byte FUN_0602991C
.L_pool_0603489C:
    .4byte 0x002706E0
.L_FUN_06029504_060348A0:
    .4byte FUN_06029504
.L_pool_060348A4:
    .4byte 0x002FD1BC
.L_pool_060348A8:
    .4byte 0x00210F00
