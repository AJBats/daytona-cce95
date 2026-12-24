/* FUN_06005478: CCE's 06005478-060054D3 */
    .global FUN_06005478
FUN_06005478:
    sts.l pr, @-r15
    mov.l .L_DAT_06011F91_060054B8, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_060054AA
    mov.l .L_FUN_06005B5E_060054BC, r3
    jsr @r3
    nop
    mov.l .L_DAT_0601335D_060054C0, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_06005496
    mov.l .L_FUN_06009738_060054C4, r3
    jsr @r3
    mov #0x1, r4
.L_06005496:
    bsr FUN_06005394
    nop
    mov.l .L_FUN_06007274_060054C8, r3
    jsr @r3
    nop
    mov.l .L_FUN_06019476_060054CC, r2
    jsr @r2
    nop
    bra .L_060054AC
    mov #0x2, r4
.L_060054AA:
    mov #0x0, r4
.L_060054AC:
    mov.l .L_DAT_06011F90_060054D0, r3
    mov #0x0, r2
    mov.b r2, @r3
    lds.l @r15+, pr
    rts
    mov r4, r0
    .balign 4
.L_DAT_06011F91_060054B8:
    .4byte DAT_06011F91
.L_FUN_06005B5E_060054BC:
    .4byte FUN_06005B5E
.L_DAT_0601335D_060054C0:
    .4byte DAT_0601335D
.L_FUN_06009738_060054C4:
    .4byte FUN_06009738
.L_FUN_06007274_060054C8:
    .4byte FUN_06007274
.L_FUN_06019476_060054CC:
    .4byte FUN_06019476
.L_DAT_06011F90_060054D0:
    .4byte DAT_06011F90
