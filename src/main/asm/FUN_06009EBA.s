/* FUN_06009EBA: CCE's 06009EBA-06009F0F */
    .global FUN_06009EBA
FUN_06009EBA:
    mov #0x6, r3
    mov.l .L_FUN_0600C9C0_06009F08, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l r4, @r15
    mov r15, r5
    add #0x10, r5
    mov r15, r14
    mov.l r13, @r5
    add #0x8, r14
    mov.l r13, @(4, r5)
    mov r14, r6
    mov.b r3, @r5
    jsr @r2
    mov r13, r4
    mov.l r0, @(4, r15)
    mov.l @r15, r3
    mov.l .L_pool_06009F0C, r2
    mov.l @r14, r1
    and r2, r1
    mov.l r1, @r3
    mov.l .L_FUN_0600A02C_06009F04, r3
    jsr @r3
    mov #-0x3, r4
    mov.l @(4, r15), r0
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06009EFC:
    .2byte 0x0082
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600A1AC_06009F00:
    .4byte FUN_0600A1AC
.L_FUN_0600A02C_06009F04:
    .4byte FUN_0600A02C
.L_FUN_0600C9C0_06009F08:
    .4byte FUN_0600C9C0
.L_pool_06009F0C:
    .4byte 0x00FFFFFF
