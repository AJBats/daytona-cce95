/* set_tempo_mode: CCE's 5256-526D
 * Writes a sequence's byte at 0x21. */
    .global set_tempo_mode
set_tempo_mode:
    bsr.w sequence_memory
    andi.w #0x7, d0
    move.w #0x60, d7
    mulu d0, d7
    adda.l d7, a6
    move.b d1, 0x21(a6)
    or.w d0, d0
    rts
