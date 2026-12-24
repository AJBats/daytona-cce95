/* pack_unlocks: CCE's 06034E80-06034ECD
 * Packs the bits of 002FC087 on */

/* Ultimate, save_ext_bkup:
 * The records file's extension (src/main/load/ext_pack.s): BKUP.BIN's helper for the three bytes of
 * 002FC087-002FC08A, one each way, now hands its stream pointer to the main program's, which packs
 * them as CCE did and then the 64 bytes of our settings.
 */

    .global pack_unlocks
    /* == Ultimate: save_ext_bkup == */
pack_unlocks:
    mov.l .L_save_place_06034E88, r4
    mov.l .L_pool_06034E8C, r0
    jmp @r0
    nop
    .balign 4
.L_save_place_06034E88:
    .4byte save_place
.L_pool_06034E8C:
    .4byte main_ext_pack  /* ext_pack */
