/* FUN_06009FAE: CCE's 06009FAE-06009FD9 */
    .global FUN_06009FAE
FUN_06009FAE:
    mov #0x11, r3
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov #0x0, r13
    add #-0x8, r15
    mov r15, r14
    mov.l r13, @r14
    mov r14, r5
    mov.l r13, @(4, r14)
    mov.b r3, @r14
    bsr FUN_06009F54
    add #0x1, r5
    mov.l .L_FUN_0600C9C4_0600A008, r3
    mov r14, r5
    jsr @r3
    mov r13, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
