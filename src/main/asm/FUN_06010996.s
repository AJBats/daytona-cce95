/* FUN_06010996: CCE's 06010996-060109DB
 * Nothing in the program leads here. */
    .global FUN_06010996
FUN_06010996:
    mov #0x67, r3
    mov.l .L_FUN_0600C9C0_060109D8, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r4, @r15
    mov r15, r5
    add #0xC, r5
    mov r15, r14
    mov.l r13, @r5
    add #0x4, r14
    mov.l r13, @(4, r5)
    mov r14, r6
    mov.b r3, @r5
    jsr @r2
    mov r13, r4
    mov r0, r4
    mov.l @r15, r3
    mov.b @(1, r14), r0
    extu.b r0, r0
    mov.l r0, @r3
    mov r4, r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060109D0:
    .2byte 0x0080
.L_wpool_060109D2:
    .2byte 0x0100
    .balign 4
.L_FUN_0600C9C4_060109D4:
    .4byte FUN_0600C9C4
.L_FUN_0600C9C0_060109D8:
    .4byte FUN_0600C9C0
