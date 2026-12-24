/* FUN_060085CA: CCE's 060085CA-0600861F */
    .global FUN_060085CA
FUN_060085CA:
    mov.l .L_DAT_060135D0_06008614, r3
    mov.l .L_DAT_060072C4_06008618, r2
    mov r3, r5
    mov.w @r2, r0
    mov.w r0, @r3
    mov.w @(2, r2), r0
    mov.w r0, @(2, r3)
    mov.w @(4, r2), r0
    mov.w r0, @(4, r3)
    mov.w @(6, r2), r0
    mov.w r0, @(6, r3)
    mov.w @(8, r2), r0
    mov.w r0, @(8, r3)
    mov.w @(10, r2), r0
    mov.w r0, @(10, r3)
    mov.l .L_DAT_060131C4_0600861C, r0
    mov.b @r0, r0
    mov.b r0, @(12, r5)
    mov.l r4, @(16, r5)
    mov r3, r4
    bra FUN_06008472
    mov #0x14, r5
    .2byte 0xFFFF
    .balign 4
.L_DAT_060135CC_060085F8:
    .4byte DAT_060135CC
.L_FUN_0600845C_060085FC:
    .4byte FUN_0600845C
.L_FUN_06007500_06008600:
    .4byte FUN_06007500
.L_pool_06008604:
    .4byte DAT_060133FC + 0x20000000
.L_DAT_060134B4_06008608:
    .4byte DAT_060134B4
.L_pool_0600860C:
    .4byte 0x20000000
.L_DAT_060133FC_06008610:
    .4byte DAT_060133FC
.L_DAT_060135D0_06008614:
    .4byte DAT_060135D0
.L_DAT_060072C4_06008618:
    .4byte DAT_060072C4
.L_DAT_060131C4_0600861C:
    .4byte DAT_060131C4
