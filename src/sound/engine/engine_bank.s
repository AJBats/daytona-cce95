/* engine_bank: CCE's 1C2E-1C3B
 * Notes the tone bank of an engine and resets it. */
    .global engine_bank
engine_bank:
    move.l d2, 0x18(a3)
    movea.l 0x18(a1), a2
    bsr.w reset_engine
    rts
