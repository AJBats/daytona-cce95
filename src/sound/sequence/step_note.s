/* step_note: CCE's 56FE-576B
 * Counts a note's time down and ends it. */
    .global step_note
step_note:
    btst #0x7, (a5)
    beq.w .L_576A
    movea.l 0x8(a5), a6
    btst #0x6, (a6)
    bne.w .L_576A
    move.l 0x14(a6), d0
    sub.l d0, 0x4(a5)
    beq.w .L_5722
    bpl.w .L_576A
.L_5722:
    move.b 0x1(a5), d0
    move.b 0x2(a5), d1
    move.b 0x3(a5), d2
    move.b 0x0(a5), d3
    andi.b #0x1, d3
    andi.b #0xf, d0
    ori.b #0x80, d0
    bsr.w send_message
    bclr #0x7, (a5)
    subq.b #0x1, 0x20(a6)
    bne.w .L_576A
    btst #0x0, (a6)
    beq.w .L_576A
    move.b #0x0, (a6)
    move.b #0x0, 0x2(a6)
    move.b #0x0, 0x3(a6)
    bsr.w report_state
.L_576A:
    rts
