/* FUN_06010904: CCE's 06010904-0601092D
 * Nothing in the program leads here. */
    .global FUN_06010904
FUN_06010904:
    mov.l r14, @-r15
    mov #0x0, r6
    sts.l pr, @-r15
    mov #0x64, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov r4, r0
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.b r0, @(4, r14)
    mov r5, r0
    mov.w .L_wpool_060109D0, r4
    mov.w r0, @(6, r14)
    mov.l .L_FUN_0600C9C4_060109D4, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
