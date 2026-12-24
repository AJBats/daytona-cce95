/* send_message: CCE's 5B02-5B73
 * Puts a sequence's MIDI message in the queue, a note's strength less the sequence's own level. */
    .global send_message
send_message:
    movem.l d5-d7, -(a7)
    movea.l #0x7000, a0
    lea 0x1840(a0), a1
    lea 0x1a00(a0), a2
    move.b d0, d5
    move.b d0, d6
    andi.b #0xf0, d0
    cmpi.b #0x90, d0
    bne.w .L_5B3C
    move.b 0x22(a6), d7
    btst #0x4, (a6)
    beq.w .L_5B34
    move.b 0x24(a6), d7
.L_5B34:
    sub.b d7, d2
    bcc.w .L_5B3C
    clr.b d2
.L_5B3C:
    lsr.b #0x4, d5
    andi.b #0x7, d5
    andi.b #0xf, d6
    lsl.b #0x4, d3
    or.b d3, d6
    move.b 0x1(a6), d7
    lsl.b #0x5, d7
    or.b d7, d6
    clr.l d7
    move.w sr, -(a7)
    move.w #0x2700, sr
    move.b (a1), d7
    addq.b #0x1, (a1)
    add.w d7, d7
    add.w d7, d7
    adda.l d7, a2
    move.b d5, (a2)+
    move.b d6, (a2)+
    move.b d1, (a2)+
    move.b d2, (a2)+
    move.w (a7)+, sr
    movem.l (a7)+, d5-d7
    rts
