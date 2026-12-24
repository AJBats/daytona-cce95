/* puffs_step: CCE's 06040DCC-06040E1B
 * A tick of player r4's dust puffs. */
    .global puffs_step
puffs_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06040E14, r14
    tst r4, r4
    bt/s .L_06040DE6
    mov #0x8, r13
    mov.l .L_pool_06040E18, r14
.L_06040DE6:
    mov.b @(0, r14), r0
    tst r0, r0
    bt .L_06040DFA
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l @(8, r14), r0
    jsr @r0
    nop
    mov.l @r15+, r13
    mov.l @r15+, r14
.L_06040DFA:
    dt r13
    bf/s .L_06040DE6
    add #0x44, r14
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06040E12:
    .2byte 0x0000
    .balign 4
.L_pool_06040E14:
    .4byte DAT_06052A18
.L_pool_06040E18:
    .4byte DAT_06052C38
