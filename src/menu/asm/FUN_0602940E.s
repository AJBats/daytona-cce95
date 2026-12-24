/* FUN_0602940E: CCE's 0602940E-0602941F
 * Nothing in the program leads here. */
    .global FUN_0602940E
FUN_0602940E:
    mov #0x10, r3
    mov.l .L_pool_06029484, r7
    sts.l pr, @-r15
    bsr FUN_060292F6
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
