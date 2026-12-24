/* FUN_06057958: CCE's 06057958-06057997 */
    .global FUN_06057958
FUN_06057958:
    sts.l pr, @-r15
    mov #0x0, r3
    mov.l .L_DAT_06057954_06057A68, r2
    add #-0x10, r15
    mov.l r4, @(4, r15)
    mov.l r5, @(8, r15)
    mov.l r6, @r15
    bsr FUN_06057998
    mov.l r3, @r2
    mov.l r0, @(12, r15)
    mov.l .L_pool_06057A6C, r2
    mov.l @r2, r3
    mov.l @r15, r6
    mov.l @(8, r15), r5
    mov.l @(4, r15), r4
    jsr @r3
    nop
    mov.l @(12, r15), r4
    bsr FUN_060579E8
    nop
    bsr FUN_06057A8C
    nop
    tst r0, r0
    bt .L_06057990
    mov.l @r15, r3
    mov #0x3, r2
    add #0x8, r3
    mov.w r2, @r3
.L_06057990:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
