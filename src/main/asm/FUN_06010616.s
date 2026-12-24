/* FUN_06010616: CCE's 06010616-0601064B */
    .global FUN_06010616
FUN_06010616:
    mov #0x0, r6
    mov.l r14, @-r15
    mov #0x48, r3
    sts.l pr, @-r15
    mov r4, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov.l .L_FUN_0600C9C4_06010640, r3
    mov r5, r0
    mov.b r0, @(4, r14)
    mov r14, r5
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_FUN_0600C9C4_06010640:
    .4byte FUN_0600C9C4
.L_FUN_0600C9C0_06010644:
    .4byte FUN_0600C9C0
.L_pool_06010648:
    .4byte 0x00FFFFFF
