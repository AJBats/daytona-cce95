/* FUN_06010850: CCE's 06010850-06010879 */
    .global FUN_06010850
FUN_06010850:
    mov.l r14, @-r15
    mov #0x0, r6
    sts.l pr, @-r15
    mov #0x60, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov r4, r0
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov r5, r0
    mov.l .L_FUN_0600C9C4_060109D4, r3
    mov r14, r5
    mov.b r0, @(2, r14)
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
