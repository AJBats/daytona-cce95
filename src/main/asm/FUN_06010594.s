/* FUN_06010594: CCE's 06010594-060105C7 */
    .global FUN_06010594
FUN_06010594:
    mov.l r14, @-r15
    mov #0x0, r3
    sts.l pr, @-r15
    mov r5, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r3, @r14
    mov r3, r2
    mov.l r3, @(4, r14)
    mov r14, r5
    mov #0x46, r3
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov r6, r0
    mov.l .L_FUN_0600C9C4_06010640, r3
    mov.b r0, @(2, r14)
    mov r7, r0
    mov.b r0, @(3, r14)
    mov r4, r0
    mov.b r0, @(4, r14)
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
