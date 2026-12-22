/* FUN_06045678: CCE's 06045678-06045697 */
    .global FUN_06045678
FUN_06045678:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr FUN_06045698
    nop
    lds.l @r15+, pr
    mov.l @r15+, r14
    rts
    nop
.L_wpool_06045688:
    .2byte 0x0200
.L_wpool_0604568A:
    .2byte 0x1600
.L_wpool_0604568C:
    .2byte 0x0C00
.L_wpool_0604568E:
    .2byte 0x1800
    .balign 4
.L_pool_06045690:
    .4byte 0x06057800
.L_pool_06045694:
    .4byte 0x06057C00
