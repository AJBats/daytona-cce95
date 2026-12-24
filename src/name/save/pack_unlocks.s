/* pack_unlocks: CCE's 0602E814-0602E861
 * Packs the bits of 002FC087 on */

/* Ultimate, save_ext_name:
 * The records file's extension (src/main/load/ext_pack.s): NAME.BIN's helper for the three bytes of
 * 002FC087-002FC08A, one each way, now hands its stream pointer to the main program's, which packs
 * them as CCE did and then the 64 bytes of our settings.
 */

    .global pack_unlocks
    /* == Ultimate: save_ext_name == */
pack_unlocks:
    mov.l .L_save_place_0602E81C, r4
    mov.l .L_pool_0602E820, r0
    jmp @r0
    nop
    .balign 4
.L_save_place_0602E81C:
    .4byte save_place
.L_pool_0602E820:
    .4byte main_ext_pack  /* ext_pack */
