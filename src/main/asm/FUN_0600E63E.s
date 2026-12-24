/* FUN_0600E63E: CCE's 0600E63E-0600E673
 * Nothing in the program leads here. */
    .global FUN_0600E63E
FUN_0600E63E:
    mov r6, r2
    mov.l .L_FUN_060095B8_0600E7D0, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    mov.l r5, @(24, r14)
    mov r14, r1
    add #0x10, r1
    jsr @r3
    mov #0x6, r0
    mov #0x0, r2
    mov.l .L_FUN_0600EDC8_0600E7D4, r3
    mov r2, r7
    mov.l r2, @-r15
    jsr @r3
    mov.l @(12, r14), r4
    mov r0, r4
    tst r4, r4
    bf/s .L_0600E66E
    add #0x4, r15
    lds.l @r15+, pr
    mov.l .L_FUN_0600F6AE_0600E7C8, r3
    jmp @r3
    mov.l @r15+, r14
.L_0600E66E:
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
