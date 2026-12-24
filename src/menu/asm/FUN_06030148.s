/* FUN_06030148: CCE's 06030148-0603016B */
    .global FUN_06030148
FUN_06030148:
    sts.l pr, @-r15
    mov.l .L_FUN_0602EB6C_060302E4, r3
    jsr @r3
    nop
    mov.l .L_pool_060302E0, r3
    mov #0x35, r7
    mov.l .L_FUN_06028B80_060302D4, r1
    mov #0x60, r2
    mov.l r2, @-r15
    mov #0x23, r6
    mov.l r3, @-r15
    mov #0x1B, r5
    jsr @r1
    mov #0x4, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
