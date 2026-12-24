/* end_notes: CCE's 59CA-5A1B
 * Ends the notes a sequence has going. d7: forgets them too. */
    .global end_notes
end_notes:
    movem.l d6/a5, -(a7)
    move.w #0x1f, d6
.L_59D2:
    btst #0x7, (a5)
    beq.w .L_5A0C
    cmpa.l 0x8(a5), a6
    bne.w .L_5A0C
    tst.b d7
    beq.w .L_59EC
    bclr #0x7, (a5)
.L_59EC:
    move.b 0x1(a5), d0
    move.b 0x2(a5), d1
    move.b 0x3(a5), d2
    move.b 0x0(a5), d3
    andi.b #0x1, d3
    andi.b #0xf, d0
    ori.b #0x80, d0
    bsr.w send_message
.L_5A0C:
    adda.l #0xc, a5
    dbra d6, .L_59D2
    movem.l (a7)+, d6/a5
    rts
