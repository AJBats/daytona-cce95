/* FUN_0600C958: CCE's 0600C958-0600C981
 * Nothing in the program leads here. */
    .global FUN_0600C958
FUN_0600C958:
    mov.l r14, @-r15
    mov #0x0, r7
    sts.l pr, @-r15
    mov #0x74, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov r4, r0
    mov.l r7, @(4, r14)
    mov.l r6, @r14
    mov.b r3, @r14
    mov.l r5, @(4, r14)
    mov.b r0, @(4, r14)
    mov.w .L_wpool_0600C9AA, r4
    mov.l .L_FUN_0600C9C4_0600C9AC, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
