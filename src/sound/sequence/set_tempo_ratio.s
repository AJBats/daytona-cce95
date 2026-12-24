/* set_tempo_ratio: CCE's 526E-5285
 * Notes a tempo change and sets it. */
    .global set_tempo_ratio
set_tempo_ratio:
    bsr.w sequence_memory
    andi.w #0x7, d0
    move.w #0x60, d7
    mulu d0, d7
    adda.l d7, a6
    move.w d2, 0x36(a6)
    bra.w .L_521A
