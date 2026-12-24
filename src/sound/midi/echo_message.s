/* echo_message: CCE's 336E-33CD
 * Writes a message to the MIDI output buffer. */
    .global echo_message
echo_message:
    lea 0x2000(a6), a2
    move.w 0x1868(a6), d4
    andi.w #0x3ff, d4
    move.b (a1), d0
    lsl.b #0x4, d0
    ori.b #0x80, d0
    move.b 0x1(a1), d1
    andi.b #0xf, d1
    or.b d1, d0
    move.b d0, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    cmpi.b #0xc0, d0
    bcs.w .L_33B0
    cmpi.b #0xe0, d0
    bcc.w .L_33B0
    move.b 0x2(a1), (a2,d4.w)
    bra.w .L_33C2
.L_33B0:
    move.b 0x2(a1), (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.b 0x3(a1), (a2,d4.w)
.L_33C2:
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.w d4, 0x1868(a6)
    rts
