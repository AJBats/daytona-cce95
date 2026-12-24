/* FUN_06033EC4: CCE's 06033EC4-06033EFD
 * Nothing in the program leads here. */
    .global FUN_06033EC4
FUN_06033EC4:
    sts.l pr, @-r15
    bsr FUN_06033EA2
    nop
    mov.l .L_pool_06033EE0, r0
    cmp/gt r4, r0
    bt .L_06033ED2
    mov r0, r4
.L_06033ED2:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_06033ED8:
    .4byte .L_06033DBA
.L_FUN_06034906_06033EDC:
    .4byte FUN_06034906
.L_pool_06033EE0:
    .4byte 0x013FE000
.L_pool_06033EE4:
    .4byte 0x55555555
    .balign 4
DAT_06033EE8:
    .2byte .L_06033E10 - .L_base_06033E0E
    .2byte .L_06033E1C - .L_base_06033E0E
    .2byte FUN_06033E34 - .L_base_06033E0E
    .2byte .L_06033E48 - .L_base_06033E0E
    .2byte FUN_06033E62 - .L_base_06033E0E
    .2byte 0x0009
    .balign 4
DAT_06033EF4:
    .2byte .L_06033E88 - .L_base_06033E88
    .2byte .L_06033E94 - .L_base_06033E88
    .2byte FUN_06033EA2 - .L_base_06033E88
    .2byte .L_06033EB0 - .L_base_06033E88
    .2byte FUN_06033EC4 - .L_base_06033E88
