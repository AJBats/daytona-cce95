/* FUN_0600EDC8: CCE's 0600EDC8-0600EE73 */
    .global FUN_0600EDC8
FUN_0600EDC8:
    mov.l r14, @-r15
    mov #0x54, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_060136EC_0600EDF8, r14
    mov.l @r14, r13
    mov.l @(r0, r13), r12
    mov r13, r0
    add #0x18, r0
    mov.b @(r0, r4), r0
    cmp/eq #0x1, r0
    bt .L_0600EDE8
    bra .L_0600EE68
    mov #-0x7, r0
.L_0600EDE8:
    mov #0x18, r2
    cmp/ge r2, r12
    bf .L_0600EE0C
    bra .L_0600EE68
    mov #-0x8, r0
    .2byte 0xFFFF
    .balign 4
.L_FUN_0601001A_0600EDF4:
    .4byte FUN_0601001A
.L_DAT_060136EC_0600EDF8:
    .4byte DAT_060136EC
.L_DAT_060136E8_0600EDFC:
    .4byte DAT_060136E8
.L_pool_0600EE00:
    .4byte 0x00030000
.L_FUN_06009D84_0600EE04:
    .4byte FUN_06009D84
.L_pool_0600EE08:
    .4byte 0x00FFFFFF
.L_0600EE0C:
    mov #0x58, r0
    mov.l @(r0, r13), r1
    tst r1, r1
    bf .L_0600EE1A
    mov #0x1, r3
    mov #0x58, r0
    mov.l r3, @(r0, r13)
.L_0600EE1A:
    mov r12, r13
    mov.l @r14, r3
    mov r5, r0
    shll2 r13
    shll2 r13
    add #0x5C, r3
    add r13, r3
    mov.b r4, @r3
    mov r6, r2
    mov.l @r14, r3
    add #0x5C, r3
    add r13, r3
    mov.b r0, @(1, r3)
    mov.l @r14, r1
    add #0x5C, r1
    mov.l .L_FUN_060095B8_0600EF3C, r3
    add r13, r1
    add #0x2, r1
    jsr @r3
    mov #0x6, r0
    mov #0x54, r0
    mov.l @r14, r3
    mov r15, r4
    add #0x5C, r3
    add r13, r3
    mov.l r7, @(8, r3)
    mov.l @r14, r2
    mov r2, r3
    add #0x5C, r3
    mov.l @(20, r15), r2
    add r3, r13
    mov.l r2, @(12, r13)
    mov.l @r14, r3
    mov.l @(r0, r3), r2
    add #0x1, r2
    mov.l r2, @(r0, r3)
    bsr FUN_0600F6CE
    nop
    mov #0x0, r0
.L_0600EE68:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
