/* FUN_0603830C: CCE's 0603830C-0603833B
 * Nothing in the program leads here. */
    .global FUN_0603830C
FUN_0603830C:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr FUN_0603833C
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    rts
    nop
    .balign 4
.L_DAT_0603818C_06038334:
    .4byte DAT_0603818C
.L_DAT_06057800_06038338:
    .4byte DAT_06057800
