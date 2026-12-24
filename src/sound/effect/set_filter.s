/* set_filter: CCE's 4FFA-5045
 * Puts the four coefficients of filter d1 of the table into the DSP, in place d0. */
    .global set_filter
set_filter:
    movea.w #0x480, a0
    move.b 0x4(a0), d2
    andi.b #0x30, d2
    beq.w state_kept
    movea.l #0x100700, a1
    lea filter_table.l, a2
    moveq #3, d3
    btst #0x4, d2
    beq.s .L_5022
    move.b #0x7, d3
.L_5022:
    and.l d3, d0
    lsl.l #0x3, d0
    andi.l #0x1f, d1
    lsl.l #0x3, d1
    clr.l d7
    move.b 0x5(a0), d7
    adda.l d7, a1
    adda.l d0, a1
    adda.l d1, a2
    move.w (a2)+, (a1)+
    move.w (a2)+, (a1)+
    move.w (a2)+, (a1)+
    move.w (a2)+, (a1)+
    bra.w state_kept
