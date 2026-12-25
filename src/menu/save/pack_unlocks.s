/* pack_unlocks: CCE's 06037A24-06037A71
 * Packs the bits of 002FC087 on; our settings go in here. */

/* Ultimate, save_ext_slct:
 * The records file's extension (src/main/load/ext_pack.s): SLCT.BIN's helper for the three bytes of
 * 002FC087-002FC08A, one each way, now hands its stream pointer to the main program's, which packs
 * them as CCE did and then the 64 bytes of our settings.
 */

    .global pack_unlocks
    /* == Ultimate: save_ext_slct == */
pack_unlocks:
    mov.l .L_save_place_06037A2C, r4
    mov.l .L_pool_06037A30, r0
    jmp @r0
    nop
    .balign 4
.L_save_place_06037A2C:
    .4byte save_place
.L_pool_06037A30:
    .4byte main_ext_pack  /* ext_pack */
