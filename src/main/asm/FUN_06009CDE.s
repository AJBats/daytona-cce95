/* FUN_06009CDE: CCE's 06009CDE-06009D3F
 * Nothing in the program leads here. */
    .global FUN_06009CDE
FUN_06009CDE:
    mov #0x1, r3
    mov.l .L_FUN_0600C9C0_06009D3C, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    mov #0x0, r12
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r5
    add #0x8, r5
    mov.l r12, @r5
    mov r15, r14
    mov.l r12, @(4, r5)
    mov r14, r6
    mov.b r3, @r5
    jsr @r2
    mov r12, r4
    mov r0, r4
    mov.b @(2, r14), r0
    mov.b r0, @r13
    mov.b @(3, r14), r0
    mov.b r0, @(1, r13)
    mov.b @(5, r14), r0
    mov.b r0, @(2, r13)
    mov.b @(6, r14), r0
    mov.b r0, @(3, r13)
    mov.b @(7, r14), r0
    mov.b r0, @(4, r13)
    mov r4, r0
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06009D26:
    .2byte 0x00FF
.L_wpool_06009D28:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600C9D6_06009D2C:
    .4byte FUN_0600C9D6
.L_FUN_0600CA70_06009D30:
    .4byte FUN_0600CA70
.L_FUN_0600CA38_06009D34:
    .4byte FUN_0600CA38
.L_FUN_0600A1F6_06009D38:
    .4byte FUN_0600A1F6
.L_FUN_0600C9C0_06009D3C:
    .4byte FUN_0600C9C0
