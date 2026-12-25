/* FUN_0602A6D4: CCE's 0602A6D4-0602A6EB
 * Nothing in the program leads here. */
    .global FUN_0602A6D4
FUN_0602A6D4:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_0605782C_0602A6E4, r1
    bt .L_0602A6E0
    mov.l .L_DAT_06057C2C_0602A6E8, r1
.L_0602A6E0:
    rts
    mov.l @r1, r4
    .balign 4
.L_DAT_0605782C_0602A6E4:
    .4byte DAT_0605782C
.L_DAT_06057C2C_0602A6E8:
    .4byte DAT_06057C2C
