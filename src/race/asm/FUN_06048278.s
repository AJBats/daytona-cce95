/* FUN_06048278: CCE's 06048278-0604828B */
    .global FUN_06048278
FUN_06048278:
    sts.l pr, @-r15
    mov.l .L_pool_06048288, r6
    bsr FUN_060482A8
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06048286:
    .2byte 0x0000
    .balign 4
.L_pool_06048288:
    .4byte 0x06054918
