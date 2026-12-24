/* FUN_0603027C: CCE's 0603027C-06030299 */
    .global FUN_0603027C
FUN_0603027C:
    sts.l pr, @-r15
    mov #0x60, r3
    mov.l .L_pool_060302E0, r2
    mov #0x23, r7
    mov.l .L_FUN_06028B80_060302D4, r1
    mov #0x21, r5
    mov.l r3, @-r15
    mov r7, r6
    mov.l r2, @-r15
    jsr @r1
    mov #0x4, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
