/* FUN_0602E0CA: CCE's 0602E0CA-0602E0DF
 * Nothing in the program leads here. */
    .global FUN_0602E0CA
FUN_0602E0CA:
    sts.l pr, @-r15
    bsr FUN_0602E09C
    nop
    mov.l .L_pool_0602E148, r0
    cmp/gt r4, r0
    bt .L_0602E0D8
    mov r0, r4
.L_0602E0D8:
    lds.l @r15+, pr
    rts
    nop
    nop
