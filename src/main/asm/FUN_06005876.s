/* FUN_06005876: CCE's 06005876-060058B3 */
    .global FUN_06005876
FUN_06005876:
    mov.l .L_DAT_06011FA8_060058A8, r5
    mov r5, r4
    mov r5, r6
    add #0x10, r6
    cmp/hs r6, r4
    bt/s .L_06005890
    mov #0x0, r5
.L_06005884:
    mov.l r5, @r4
    add #0x4, r4
    mov.l r5, @r4
    add #0x4, r4
    cmp/hs r6, r4
    bf .L_06005884
.L_06005890:
    rts
    nop
    .balign 4
.L_DAT_06011F9B_06005894:
    .4byte DAT_06011F9B
.L_DAT_06011F9A_06005898:
    .4byte DAT_06011F9A
.L_DAT_06011FA6_0600589C:
    .4byte DAT_06011FA6
.L_DAT_06011FA4_060058A0:
    .4byte DAT_06011FA4
.L_DAT_06011F9F_060058A4:
    .4byte DAT_06011F9F
.L_DAT_06011FA8_060058A8:
    .4byte DAT_06011FA8
.L_FUN_06007300_060058AC:
    .4byte FUN_06007300
.L_DAT_06011F89_060058B0:
    .4byte DAT_06011F89
