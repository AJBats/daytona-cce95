/* FUN_0602EBE0: CCE's 0602EBE0-0602EC07
 * Nothing in the program leads here. */
    .global FUN_0602EBE0
FUN_0602EBE0:
    mov.l r14, @-r15
    mov #0x70, r3
    mov.l .L_pool_0602ECD8, r2
    mov #0x2F, r6
    mov.l .L_FUN_06028B80_0602ECDC, r1
    mov r4, r14
    sts.l pr, @-r15
    shll2 r14
    mov.l r3, @-r15
    add #0x1E, r14
    mov.l r2, @-r15
    mov r14, r7
    add #0x4, r7
    mov r14, r5
    jsr @r1
    mov #0x27, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
