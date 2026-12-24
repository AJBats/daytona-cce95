/* load_models: CCE's 06048278-0604828B
 * Unpacks the models at r4 to the next free place, and writes each one's address in the table at
 * r5. */
    .global load_models
load_models:
    sts.l pr, @-r15
    mov.l .L_pool_06048288, r6
    bsr unpack_with_index
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06048286:
    .2byte 0x0000
    .balign 4
.L_pool_06048288:
    .4byte DAT_06054918
