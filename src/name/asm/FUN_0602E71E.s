/* FUN_0602E71E: CCE's 0602E71E-0602E78B
 * Nothing in the program leads here. */
    .global FUN_0602E71E
FUN_0602E71E:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    mov r13, r14
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_FUN_0602A428_0602E780, r10
    mov.l .L_FUN_0602A2E4_0602E788, r11
.L_0602E734:
    jsr @r11
    nop
    mov r0, r4
    extu.b r4, r3
    tst r3, r3
    bf .L_0602E750
    jsr @r10
    nop
    tst r0, r0
    bt/s .L_0602E74E
    add #0x1, r14
    bra .L_0602E750
    mov r13, r4
.L_0602E74E:
    mov r12, r4
.L_0602E750:
    extu.b r4, r2
    tst r2, r2
    bt .L_0602E75E
    extu.b r14, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_0602E734
.L_0602E75E:
    mov r4, r0
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602E76E:
    .2byte 0xFF68
.L_wpool_0602E770:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_DAT_0603BCE8_0602E774:
    .4byte DAT_0603BCE8
.L_DAT_0603F8CC_0602E778:
    .4byte DAT_0603F8CC
.L_FUN_06040AB8_0602E77C:
    .4byte FUN_06040AB8
.L_FUN_0602A428_0602E780:
    .4byte FUN_0602A428
.L_FUN_0602A306_0602E784:
    .4byte FUN_0602A306
.L_FUN_0602A2E4_0602E788:
    .4byte FUN_0602A2E4
