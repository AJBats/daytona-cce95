/* queue_message: CCE's 3070-30B1
 * Puts a MIDI message (d1 status, d2, d3) in the queue at 0x8A00. patch_midi_channel changes an
 * instruction in it. */
    .global queue_message
queue_message:
    movea.l #0x8a00, a0
    moveq #0, d4
    move.w sr, -(a7)
    ori.w #0x2700, sr
    move.b 0x1840(a6), d4
    addq.b #0x1, d4
    move.b d4, 0x1840(a6)
    subq.b #0x1, d4
    add.w d4, d4
    add.w d4, d4
    move.b d2, 0x2(a0,d4.w)
    move.b d3, 0x3(a0,d4.w)
    move.b d1, d0
    andi.b #0xf, d0
    .global queue_status
queue_status:
    ori.b #0xe0, d0
    move.b d0, 0x1(a0,d4.w)
    lsr.b #0x4, d1
    andi.b #0x7, d1
    move.b d1, (a0,d4.w)
    move.w (a7)+, sr
    rts
