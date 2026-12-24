/* command_midi: CCE's 219C-21C1
 * Command 9: puts a MIDI message straight in the queue. */
    .global command_midi
command_midi:
    lea 0x7000.w, a6
    move.w sr, -(a7)
    move.w #0x2700, sr
    clr.w d0
    move.b 0x1840(a6), d0
    addq.b #0x1, 0x1840(a6)
    add.w d0, d0
    add.w d0, d0
    lea 0x1a00(a6), a6
    adda.w d0, a6
    move.l (a0)+, (a6)+
    move.w (a7)+, sr
    or.w d0, d0
    rts
