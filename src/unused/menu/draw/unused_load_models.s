/* unused_load_models: CCE's 0603AF5C-0603AF6F
 * Unpacks the models at r4 to the next free place, and writes each one's address in the table at
 * r5. */
    .global unused_load_models
unused_load_models:
    sts.l pr, @-r15
    mov.l .L_DAT_06057944_0603AF6C, r6
    bsr unused_unpack_with_index
    nop
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_DAT_06057944_0603AF6C:
    .4byte DAT_06057944
