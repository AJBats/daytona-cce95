/* FUN_0602B186: CCE's 0602B186-0602B19B
 * Nothing in the program leads here. */
    .global FUN_0602B186
FUN_0602B186:
    sts.l pr, @-r15
    bsr FUN_0602B158
    nop
    mov.l .L_pool_0602B204, r0
    cmp/gt r4, r0
    bt .L_0602B194
    mov r0, r4
.L_0602B194:
    lds.l @r15+, pr
    rts
    nop
    nop
