/* FUN_0602A6BC: CCE's 0602A6BC-0602A6D3
 * Nothing in the program leads here. */
    .global FUN_0602A6BC
FUN_0602A6BC:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_0605782C_0602A6CC, r1
    bt .L_0602A6C8
    mov.l .L_DAT_06057C2C_0602A6D0, r1
.L_0602A6C8:
    rts
    mov.l r4, @r1
    .balign 4
.L_DAT_0605782C_0602A6CC:
    .4byte DAT_0605782C
.L_DAT_06057C2C_0602A6D0:
    .4byte DAT_06057C2C
