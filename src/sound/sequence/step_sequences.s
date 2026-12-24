/* step_sequences: CCE's 5172-51ED
 * The timer's work: the notes that are due to end, the analyser, and a step for each of the 8
 * sequences. */
    .global step_sequences
step_sequences:
    bsr.w sequence_memory
    movem.l d0-d7/a0-a7, -(a7)
    movea.w #0x480, a0
    move.b 0x4(a0), d4
    andi.b #0xc0, d4
    movem.l (a7)+, d0-d7/a0-a7
    move.b 0x2(a4), d0
    bpl.w .L_5196
    bsr.w analyse_volume
.L_5196:
    bsr.w report_streams
    move.w #0x1f, d7
.L_519E:
    bsr.w step_note
    lea 0xc(a5), a5
    dbra d7, .L_519E
    bsr.w sequence_memory
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    lea 0x60(a6), a6
    bsr.w step_sequence
    or.w d0, d0
    rts
