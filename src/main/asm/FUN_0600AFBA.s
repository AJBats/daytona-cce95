/* FUN_0600AFBA: CCE's 0600AFBA-0600B007
 * Nothing in the program leads here. */
    .global FUN_0600AFBA
FUN_0600AFBA:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0x4, r15
    tst r14, r14
    mov.l r5, @r15
    bf .L_0600AFE0
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    bra FUN_0600B388
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013620_0600AFD4:
    .4byte DAT_06013620
.L_FUN_0600D3CA_0600AFD8:
    .4byte FUN_0600D3CA
.L_FUN_0600D424_0600AFDC:
    .4byte FUN_0600D424
.L_0600AFE0:
    mov.w .L_wpool_0600B0D8, r7
    mov #0x0, r5
    mov.l .L_FUN_0600DC18_0600B0E4, r2
    mov r14, r4
    mov.l .L_pool_0600B0E0, r6
    jsr @r2
    add #0x6C, r4
    mov #0x4, r5
    mov.l .L_FUN_0600D3CA_0600B0E8, r3
    mov r14, r4
    jsr @r3
    add #0x6C, r4
    mov.l @r15, r5
    mov r14, r4
    mov.l .L_FUN_0600DC24_0600B0EC, r3
    mov r14, r6
    add #0x4, r15
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
