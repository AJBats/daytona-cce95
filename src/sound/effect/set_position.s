/* set_position: CCE's 5046-5075
 * Writes a direction, distance and height to 0x488 for the effect. */
    .global set_position
set_position:
    movea.w #0x480, a0
    move.b 0x4(a0), d4
    andi.b #0xc0, d4
    beq.w state_kept
    adda.l #0x8, a0
    move.b d0, (a0)+
    move.b d1, (a0)+
    move.b d2, (a0)+
    move.b #0x80, (a0)+
    move.b #0x7f, (a0)+
    move.b #0x7f, (a0)+
    move.b #0x7f, (a0)
    bra.w state_kept
