/* run_message: CCE's 32F4-336D
 * Takes a MIDI message from the queue at 0x8A00 and does it: by its kind, on its channel. */
    .global run_message
run_message:
    addq.b #0x1, 0x1842(a6)
    lea 0x1000(a6), a4
    moveq #0, d1
    moveq #0, d2
    moveq #0, d3
    movea.l #0x8a00, a1
    add.w d0, d0
    add.w d0, d0
    adda.w d0, a1
.L_330E:
    bsr.w echo_message
    move.b (a1)+, d0
    move.b (a1)+, d1
    move.b d1, d2
    andi.w #0xe0, d2
    add.w d2, d2
    add.w d2, d2
    add.w d2, d2
    add.w d2, d2
    move.w d2, 0x1800(a6)
    andi.w #0x1f, d1
    cmpi.w #0x10, d1
    bcc.s .L_3354
    move.w d1, d2
    lsl.w #0x5, d2
    add.w 0x1800(a6), d2
    move.w d2, 0x180a(a6)
    move.w d1, 0x1802(a6)
    move.b (a1)+, d2
    move.b (a1), d3
    andi.w #0x7, d0
    add.w d0, d0
    movea.w message_table(pc,d0.w), a1
    jsr (a1)
    rts
.L_3354:
    move.b #0x94, d0
    bsr.w report_note_error
    rts
    .global message_table
message_table:
    .2byte note_off
    .2byte note_on
    .2byte midi_key_pressure
    .2byte midi_controller
    .2byte midi_program
    .2byte midi_pressure
    .2byte midi_pitch_bend
    .2byte midi_system
