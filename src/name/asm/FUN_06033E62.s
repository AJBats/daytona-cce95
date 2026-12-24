/* FUN_06033E62: CCE's 06033E62-06033E77
 * Nothing in the program leads here. */
    .global FUN_06033E62
FUN_06033E62:
    sts.l pr, @-r15
    bsr FUN_06033E34
    nop
    mov.l .L_pool_06033EE0, r0
    cmp/gt r4, r0
    bt .L_06033E70
    mov r0, r4
.L_06033E70:
    lds.l @r15+, pr
    rts
    nop
    nop
