/* engine_rpm: CCE's 1974-1993
 * Puts the rpm the race wrote in a3, no more than 0x2200. The high byte is the step in the tables, the low
 * one how far it is to the next. d6 is set if it changed. Our code in tone bank 0 calls it too. */
    .global engine_rpm
engine_rpm:
    /* == Ultimate: smooth engine. CCE kept the step alone, and changed at every 256 rpm only. == */
    move.w 0x2(a1), d0
    cmpi.w #0x2200, d0
    bls.s .L_1980
    move.w #0x2200, d0
.L_1980:
    cmp.w 0x2(a3), d0
    beq.s .L_198C
    move.w d0, 0x2(a3)
    st d6
.L_198C:
    rts
