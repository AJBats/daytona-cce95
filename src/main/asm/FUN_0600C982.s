/* FUN_0600C982: CCE's 0600C982-0600C9BF */
    .global FUN_0600C982
FUN_0600C982:
    mov #0x0, r4
    mov.l .L_FUN_0600A044_0600C9BC, r2
    mov #0x75, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r4, @r14
    mov.l r4, @(4, r14)
    mov.w .L_wpool_0600C9AA, r4
    jsr @r2
    mov.b r3, @r14
    mov.w .L_wpool_0600C9AA, r4
    mov.l .L_FUN_0600C9C4_0600C9AC, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600C9AA:
    .2byte 0x0200
    .balign 4
.L_FUN_0600C9C4_0600C9AC:
    .4byte FUN_0600C9C4
.L_FUN_0600C9C0_0600C9B0:
    .4byte FUN_0600C9C0
.L_pool_0600C9B4:
    .4byte 0x00FFFFFF
.L_FUN_0600A062_0600C9B8:
    .4byte FUN_0600A062
.L_FUN_0600A044_0600C9BC:
    .4byte FUN_0600A044
