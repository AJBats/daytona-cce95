/* find_tone_bank: CCE's 1D2E-1D73
 * Looks for tone bank d0 in the sound map at 0x500. d2 is its address, carry says it isn't there. */
    .global find_tone_bank
find_tone_bank:
    andi.w #0xf, d0
    lea 0x500.w, a0
    moveq #31, d7
.L_1D38:
    move.b (a0), d2
    bmi.s .L_1D68
    move.b d2, d3
    andi.b #0x70, d2
    bne.s .L_1D4C
    andi.b #0xf, d3
    cmp.b d0, d3
    beq.s .L_1D56
.L_1D4C:
    lea 0x8(a0), a0
    dbra d7, .L_1D38
    bra.s .L_1D68
.L_1D56:
    move.w (a0)+, d2
    andi.w #0xf, d2
    swap d2
    move.w (a0)+, d2
    move.b (a0), d3
    bpl.s .L_1D68
    or.w d0, d0
    rts
.L_1D68:
    bset #0x2, 0x423.w
    ori.b #0x1, ccr
.L_1D72:
    rts
