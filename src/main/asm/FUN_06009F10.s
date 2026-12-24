/* FUN_06009F10: CCE's 06009F10-06009F53 */
    .global FUN_06009F10
FUN_06009F10:
    mov.l r14, @-r15
    mov #0x10, r3
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    mov #0x0, r12
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov r14, r5
    mov.l r12, @r14
    add #0x1, r5
    mov.l r12, @(4, r14)
    mov.b r3, @r14
    bsr FUN_06009F54
    mov r13, r4
    mov #0x10, r0
    mov r14, r5
    mov.b @(r0, r13), r0
    mov r13, r4
    mov.b r0, @(4, r14)
    add #0x5, r5
    bsr FUN_06009F54
    add #0x8, r4
    mov.l .L_FUN_0600C9C4_0600A008, r2
    mov r14, r5
    jsr @r2
    mov r12, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
