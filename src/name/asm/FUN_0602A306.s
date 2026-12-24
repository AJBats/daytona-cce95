/* FUN_0602A306: CCE's 0602A306-0602A327
 * Nothing in the program leads here. */
    .global FUN_0602A306
FUN_0602A306:
    sts.l pr, @-r15
    mov.l .L_DAT_0603C880_0602A400, r6
    mov.l .L_save_names_0602A404, r5
    mov.l .L_DAT_0603F8CC_0602A414, r4
    mov.w @r4, r4
    mov.l .L_FUN_06040A58_0602A40C, r3
    jsr @r3
    extu.w r4, r4
    mov r0, r4
    mov.l .L_DAT_0603C85F_0602A410, r5
    tst r4, r4
    mov.b @r5, r3
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
