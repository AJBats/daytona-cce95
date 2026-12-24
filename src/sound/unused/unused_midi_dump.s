/* unused_midi_dump: CCE's 3160-3207
 * Exclusive message: sends a piece of sound memory. */
    .global unused_midi_dump
unused_midi_dump:
    bsr.w unused_two_nibbles
    bsr.w unused_six_nibbles
    bcs.w unused_midi_refuse
    move.w 0x1868(a6), d4
    lea 0x2000(a6), a2
    moveq #4, d0
    lea unused_dump_header(pc), a0
.L_317A:
    move.b (a0)+, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    dbra d0, .L_317A
    move.b #0x41, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.b d7, d0
    lsr.b #0x4, d0
    move.b d0, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.b d7, d0
    andi.b #0xf, d0
    move.b d0, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.l d2, d0
    lsl.l #0x8, d0
    moveq #5, d1
.L_31B8:
    rol.l #0x4, d0
    andi.b #0xf, d0
    move.b d0, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    dbra d1, .L_31B8
.L_31CC:
    move.b (a1)+, d0
    move.b d0, d2
    lsr.b #0x4, d0
    move.b d0, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    andi.b #0xf, d2
    move.b d2, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    dbra d7, .L_31CC
    move.b #0xf7, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.w d4, 0x1868(a6)
    or.w d0, d0
    rts
    .global unused_dump_header
unused_dump_header:
    .byte 0xF0, 0x43, 0x79, 0x00, 0x01, 0x00
