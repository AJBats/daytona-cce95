/* FUN_0600AB30: CCE's 0600AB30-0600ABBF */
    .global FUN_0600AB30
FUN_0600AB30:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r5, @r15
    bf .L_0600AB64
    bra .L_0600AB72
    mov #-0xB, r4
    .2byte 0xFFFF
    .balign 4
.L_pool_0600AB48:
    .4byte 0x7FFFFFFF
.L_pool_0600AB4C:
    .4byte 0x000493E0
.L_DAT_060136E4_0600AB50:
    .4byte DAT_060136E4
.L_DAT_060136E0_0600AB54:
    .4byte DAT_060136E0
.L_FUN_0600D3DA_0600AB58:
    .4byte FUN_0600D3DA
.L_FUN_0600DC18_0600AB5C:
    .4byte FUN_0600DC18
.L_FUN_0600D42A_0600AB60:
    .4byte FUN_0600D42A
.L_0600AB64:
    mov r14, r13
    add #0xC, r13
    mov.l r13, @(4, r15)
    mov.l @(4, r14), r1
    tst r1, r1
    bt .L_0600AB7E
    mov #-0x10, r4
.L_0600AB72:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    bra FUN_0600B388
    mov.l @r15+, r14
.L_0600AB7E:
    mov.l @(4, r15), r2
    mov.l @(20, r2), r8
    bsr FUN_0600A6E6
    mov r14, r4
    mov r8, r4
    mov.l @r15, r3
    sub r0, r4
    cmp/ge r3, r4
    bt .L_0600AB94
    bra .L_0600AB96
    mov r4, r5
.L_0600AB94:
    mov.l @r15, r5
.L_0600AB96:
    bsr FUN_0600B864
    mov r13, r4
    mov #0x2, r3
    mov.l r3, @(4, r14)
    mov #0x1, r2
    mov.l r2, @(8, r14)
    bsr FUN_0600B41C
    mov r14, r4
    mov #0x0, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    bra FUN_0600B388
    mov.l @r15+, r14
FUN_0600ABB4:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
