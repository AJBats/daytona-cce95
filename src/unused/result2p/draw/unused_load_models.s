/* unused_load_models: CCE's 0602D694-0602D6A7
 * Unpacks the models at r4 to the next free place, and writes each one's address in the table at
 * r5. */
    .global unused_load_models
unused_load_models:
    sts.l pr, @-r15
    mov.l .L_pool_0602D6A4, r6
    bsr unused_unpack_with_index
    nop
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0602D6A4:
    .4byte LIB_MODEL_SPACE
