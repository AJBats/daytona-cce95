/* FUN_06005394: CCE's 06005394-060053E5 */
    .global FUN_06005394
FUN_06005394:
    mov.l r14, @-r15
    mov #0x7, r3
    mov.l .L_FUN_06007130_06005424, r2
    sts.l pr, @-r15
    mov.l .L_DAT_06011F94_06005414, r14
    jsr @r2
    mov.l r3, @r14
    mov.l .L_FUN_0600617C_0600544C, r1
    jsr @r1
    nop
    mov.l .L_FUN_0600683C_06005450, r3
    jsr @r3
    mov #0x0, r4
    mov #0x8, r2
    mov.l .L_FUN_0601925C_06005454, r3
    jsr @r3
    mov.l r2, @r14
    mov.l .L_FUN_06013AF4_06005458, r1
    jsr @r1
    nop
    mov.l .L_FUN_06005876_0600545C, r2
    mov #0x9, r3
    jsr @r2
    mov.l r3, @r14
    mov.l .L_FUN_0600753C_06005460, r3
    mov #0xA, r1
    jsr @r3
    mov.l r1, @r14
    mov.l .L_FUN_0600765C_06005464, r3
    mov #0xB, r2
    mov.l r2, @r14
    jsr @r3
    mov #0x0, r4
    mov #0xC, r2
    mov.l .L_DAT_06011F91_06005468, r1
    mov #0x1, r3
    mov.l r2, @r14
    mov.b r3, @r1
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
