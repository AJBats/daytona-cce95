/* FUN_06010418: CCE's 06010418-06010441 */
    .global FUN_06010418
FUN_06010418:
    mov.l r14, @-r15
    mov #0x0, r7
    sts.l pr, @-r15
    mov #0x40, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov r4, r0
    mov.l r7, @(4, r14)
    mov r3, r4
    mov.l r5, @r14
    mov.b r3, @r14
    mov.l r6, @(4, r14)
    mov.b r0, @(4, r14)
    mov.l .L_FUN_0600C9C4_06010640, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
