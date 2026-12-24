/* FUN_0601092E: CCE's 0601092E-06010961
 * Nothing in the program leads here. */
    .global FUN_0601092E
FUN_0601092E:
    mov #0x0, r3
    mov.l r14, @-r15
    mov r7, r0
    sts.l pr, @-r15
    mov r3, r2
    add #-0x8, r15
    mov r15, r14
    mov.l r3, @r14
    mov.l r3, @(4, r14)
    mov #0x65, r3
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov r5, r0
    mov.l .L_FUN_0600C9C4_060109D4, r3
    mov.w r0, @(2, r14)
    mov r4, r0
    mov.b r0, @(4, r14)
    mov.w .L_wpool_060109D2, r4
    mov r6, r0
    mov.w r0, @(6, r14)
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
