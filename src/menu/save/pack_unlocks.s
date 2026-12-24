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
    mov.l .L_DAT_060539CC_06037A2C, r4
    mov.l .L_pool_06037A30, r0
    jmp @r0
    nop
    .balign 4
.L_DAT_060539CC_06037A2C:
    .4byte DAT_060539CC
.L_pool_06037A30:
    .4byte main_ext_pack  /* ext_pack */
    shll2 r5
    shll r5
    shlr2 r2
    or r2, r5
    add #0x1, r1
    mov.l r1, @r4
    add #-0x1, r1
    mov.b r5, @r1
    mov.b @r6, r0
    mov #0x3, r5
    mov.l .L_pool_06037AF8, r1
    extu.b r0, r0
    mov.l @r4, r3
    and r0, r5
    mov.b @r1, r2
    add #0x1, r3
    mov.l r3, @r4
    shll2 r5
    shll2 r5
    shll r5
    or r2, r5
    add #-0x1, r3
    mov.b r5, @r3
    mov.l @r4, r2
    mov.l .L_pool_06037AFC, r0
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.b @r0, r3
    rts
    mov.b r3, @r2
