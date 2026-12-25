/* FUN_0602E12C: CCE's 0602E12C-0602E165
 * Nothing in the program leads here. */
    .global FUN_0602E12C
FUN_0602E12C:
    sts.l pr, @-r15
    bsr FUN_0602E10A
    nop
    mov.l .L_pool_0602E148, r0
    cmp/gt r4, r0
    bt .L_0602E13A
    mov r0, r4
.L_0602E13A:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_FUN_0602E022_0602E140:
    .4byte FUN_0602E022
.L_FUN_0602EB6E_0602E144:
    .4byte FUN_0602EB6E
.L_pool_0602E148:
    .4byte 0x013FE000
.L_pool_0602E14C:
    .4byte 0x55555555
    .balign 4
DAT_0602E150:
    .2byte .L_0602E078 - .L_base_0602E076
    .2byte .L_0602E084 - .L_base_0602E076
    .2byte FUN_0602E09C - .L_base_0602E076
    .2byte .L_0602E0B0 - .L_base_0602E076
    .2byte FUN_0602E0CA - .L_base_0602E076
    .2byte 0x0009
    .balign 4
DAT_0602E15C:
    .2byte .L_0602E0F0 - .L_base_0602E0F0
    .2byte .L_0602E0FC - .L_base_0602E0F0
    .2byte FUN_0602E10A - .L_base_0602E0F0
    .2byte .L_0602E118 - .L_base_0602E0F0
    .2byte FUN_0602E12C - .L_base_0602E0F0
