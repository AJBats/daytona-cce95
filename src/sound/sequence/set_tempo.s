/* set_tempo: CCE's 520A-5255
 * A sequence's step for a tempo change d2, from the song's own tempo. */
    .global set_tempo
set_tempo:
    bsr.w sequence_memory
    andi.w #0x7, d0
    move.w #0x60, d7
    mulu d0, d7
    adda.l d7, a6
.L_521A:
    tst.w d2
    bpl.w .L_5240
    neg.w d2
    addi.w #0x1000, d2
    move.l 0x30(a6), d7
    move.w #0x1000, d6
    mulu d6, d7
    divu d2, d7
    andi.l #0xffff, d7
    move.l d7, 0x14(a6)
    bra.w .L_5252
.L_5240:
    addi.w #0x1000, d2
    move.l 0x30(a6), d7
    mulu d2, d7
    lsr.l #0x8, d7
    lsr.l #0x4, d7
    move.l d7, 0x14(a6)
.L_5252:
    or.w d0, d0
    rts
