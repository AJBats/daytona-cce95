/* FUN_06007AF8: CCE's 06007AF8-06007B2D */
    .global FUN_06007AF8
FUN_06007AF8:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_06013367_06007C20, r2
    mov.b r4, @r15
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007B26
    mov #0x0, r1
    mov.l .L_DAT_06013368_06007C24, r0
    mov.b r1, @r0
    bsr FUN_06007C90
    mov #0x6, r4
    mov.b @r15, r2
    mov #0x0, r1
    mov.l .L_FUN_06007B2E_06007C30, r4
    mov.l .L_DAT_06013364_06007C28, r3
    mov.b r2, @r3
    mov.l .L_DAT_06013365_06007C2C, r2
    mov.b r1, @r2
    add #0x4, r15
    mov.l .L_FUN_06013B78_06007C34, r1
    jmp @r1
    lds.l @r15+, pr
.L_06007B26:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
