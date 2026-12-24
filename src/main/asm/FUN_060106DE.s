/* FUN_060106DE: CCE's 060106DE-0601070B */
    .global FUN_060106DE
FUN_060106DE:
    mov #0x0, r7
    mov.l r14, @-r15
    mov #0x52, r3
    sts.l pr, @-r15
    mov r5, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov r14, r5
    mov.l r7, @(4, r14)
    mov.b r3, @r14
    mov.w r0, @(2, r14)
    mov r4, r0
    mov.l .L_FUN_0600C9C4_06010844, r3
    mov.b r0, @(4, r14)
    mov r6, r0
    mov.w r0, @(6, r14)
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
