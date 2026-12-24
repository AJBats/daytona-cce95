/* FUN_0600AC04: CCE's 0600AC04-0600AC5B */
    .global FUN_0600AC04
FUN_0600AC04:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    sts.l pr, @-r15
    add #-0x4, r15
    bf .L_0600AC1E
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra FUN_0600B388
    mov.l @r15+, r14
.L_0600AC1E:
    mov #0x0, r13
    mov.l r13, @(4, r14)
    mov.l r13, @(8, r14)
    bsr FUN_0600B450
    mov r14, r4
    bsr FUN_0600B932
    mov r14, r4
    tst r0, r0
    bf/s .L_0600AC36
    mov r14, r4
    bra .L_0600AC38
    mov r13, r5
.L_0600AC36:
    mov #0x1, r5
.L_0600AC38:
    bsr FUN_0600B314
    nop
    bsr FUN_0600A6E6
    mov r14, r4
    mov.l r0, @r15
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AC50
    bra .L_0600AC52
    mov r4, r0
.L_0600AC50:
    mov.l @r15, r0
.L_0600AC52:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
