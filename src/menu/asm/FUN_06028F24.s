/* FUN_06028F24: CCE's 06028F24-06028F33 */
    .global FUN_06028F24
FUN_06028F24:
    sts.l pr, @-r15
    mov.l .L_pool_06028F78, r4
    bsr FUN_06028B02
    mov #0x10, r5
    mov.l .L_pool_06028F7C, r4
    mov #0x10, r5
    bra FUN_06028B02
    lds.l @r15+, pr
