/* FUN_0600C908: CCE's 0600C908-0600C957 */
    .global FUN_0600C908
FUN_0600C908:
    mov.l r14, @-r15
    mov #0x73, r3
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    mov r13, r0
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r5, @r15
    mov r15, r14
    add #0xC, r14
    mov r15, r12
    mov.l r13, @r14
    mov r14, r5
    mov.l r13, @(4, r14)
    add #0x4, r12
    mov.b r3, @r14
    mov r12, r6
    mov.l r4, @(4, r14)
    mov.b r0, @(4, r14)
    mov.l .L_FUN_0600C9C0_0600C9B0, r3
    jsr @r3
    mov r0, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600C940
    bra .L_0600C94C
    mov r4, r0
.L_0600C940:
    mov.l .L_pool_0600C9B4, r3
    mov.l @r12, r4
    mov.l @r15, r5
    mov.l .L_FUN_0600A062_0600C9B8, r2
    jsr @r2
    and r3, r4
.L_0600C94C:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
