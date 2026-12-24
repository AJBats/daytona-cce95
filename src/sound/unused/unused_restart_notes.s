/* unused_restart_notes: CCE's 5A1C-5A63
 * Starts a sequence's notes again. Nothing leads to it. */
    .global unused_restart_notes
unused_restart_notes:
    movem.l d6/a5, -(a7)
    move.w #0x1f, d6
.L_5A24:
    btst #0x7, (a5)
    beq.w .L_5A54
    cmpa.l 0x8(a5), a6
    bne.w .L_5A54
    move.b 0x1(a5), d0
    move.b 0x2(a5), d1
    move.b 0x3(a5), d2
    move.b 0x0(a5), d3
    andi.b #0x1, d3
    andi.b #0xf, d0
    ori.b #0x90, d0
    bsr.w send_message
.L_5A54:
    adda.l #0xc, a5
    dbra d6, .L_5A24
    movem.l (a7)+, d6/a5
    rts
