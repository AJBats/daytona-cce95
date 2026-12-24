/* FUN_06007BA0: CCE's 06007BA0-06007BE5 */
    .global FUN_06007BA0
FUN_06007BA0:
    sts.l pr, @-r15
    add #-0x1C, r15
    mov.l .L_DAT_06013367_06007C20, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007BDE
    extu.b r4, r4
    tst r4, r4
    bt/s .L_06007BC6
    mov #0x3, r5
    mov.l .L_FUN_06009FAE_06007C44, r2
    mov r15, r3
    add #0x14, r3
    mov r15, r4
    add #0x14, r4
    jsr @r2
    mov.l r5, @r3
    bra .L_06007BDE
    nop
.L_06007BC6:
    mov r15, r2
    mov.l r5, @r2
    mov r15, r3
    mov.l r5, @(8, r3)
    mov r15, r2
    mov.w .L_wpool_06007C1A, r3
    mov #0x10, r0
    mov.b r3, @(r0, r2)
    mov r15, r4
    mov.l .L_FUN_06009F10_06007C3C, r3
    jsr @r3
    nop
.L_06007BDE:
    add #0x1C, r15
    lds.l @r15+, pr
    rts
    nop
