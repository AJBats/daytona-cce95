/* FUN_0602B1E8: CCE's 0602B1E8-0602B221
 * Nothing in the program leads here. */
    .global FUN_0602B1E8
FUN_0602B1E8:
    sts.l pr, @-r15
    bsr FUN_0602B1C6
    nop
    mov.l .L_pool_0602B204, r0
    cmp/gt r4, r0
    bt .L_0602B1F6
    mov r0, r4
.L_0602B1F6:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_FUN_0602B0DE_0602B1FC:
    .4byte FUN_0602B0DE
.L_FUN_0602BC2A_0602B200:
    .4byte FUN_0602BC2A
.L_pool_0602B204:
    .4byte 0x013FE000
.L_pool_0602B208:
    .4byte 0x55555555
    .balign 4
DAT_0602B20C:
    .2byte .L_0602B134 - .L_base_0602B132
    .2byte .L_0602B140 - .L_base_0602B132
    .2byte FUN_0602B158 - .L_base_0602B132
    .2byte .L_0602B16C - .L_base_0602B132
    .2byte FUN_0602B186 - .L_base_0602B132
    .2byte 0x0009
    .balign 4
DAT_0602B218:
    .2byte .L_0602B1AC - .L_base_0602B1AC
    .2byte .L_0602B1B8 - .L_base_0602B1AC
    .2byte FUN_0602B1C6 - .L_base_0602B1AC
    .2byte .L_0602B1D4 - .L_base_0602B1AC
    .2byte FUN_0602B1E8 - .L_base_0602B1AC
