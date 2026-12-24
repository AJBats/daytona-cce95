/* midi_program: CCE's 1F54-1FC1
 * MIDI program change: gives a channel a voice of its tone bank. */
    .global midi_program
midi_program:
    andi.w #0x7f, d2
    move.w 0x180a(a6), d0
    move.l 0x4(a6,d0.w), d3
    beq.w .L_1FAE
    movea.l d3, a0
    moveq #8, d3
    add.w d2, d3
    add.w d2, d3
    cmp.w 0x0(a0), d3
    bcc.w .L_1F9A
    move.w 0x180a(a6), d0
    move.b d2, (a6,d0.w)
    moveq #0, d3
    move.w d3, 0x8(a6,d0.w)
    move.b 0x1(a6,d0.w), d3
    btst #0x6, d3
    bne.w .L_1F96
    andi.b #0x7f, d3
    move.b d3, 0x1(a6,d0.w)
.L_1F96:
    or.w d0, d0
    rts
.L_1F9A:
    move.b #0x86, d0
    bsr.w report_note_error
    bset #0x5, 0x423.w
    ori.b #0x1, ccr
    rts
.L_1FAE:
    move.b #0x87, d0
    bsr.w report_note_error
    bset #0x4, 0x423.w
    ori.b #0x1, ccr
    rts
