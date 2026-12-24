/* start: CCE's 1000-1177
 * Where the 68000 starts: checks the driver's end mark, sets everything up, then goes round: MIDI from
 * the ring buffer, commands from 0x700, and every tick of the timer the engine, sequences and slots. */
    .global start
start:
    move.w #0x2700, sr
    moveq #0, d0
    move.l d0, d1
    move.l d0, d2
    move.l d0, d3
    move.l d0, d4
    move.l d0, d5
    move.l d0, d6
    move.l d0, d7
    movea.l d0, a0
    movea.l d0, a1
    movea.l d0, a2
    movea.l d0, a3
    movea.l d0, a4
    bra.s start_checks
    .global version_text
version_text:
    .ascii "Ver- DAYTONA USA Racing Engine! << SEGASATURN >>Fri Oct 11 1996 19:24\000                          "
    .global start_checks
start_checks:
    movea.l #0x100000, a5
    movea.l #0x7000, a6
    movea.l #0xa000, a7
    bsr.w set_up_chip
    bsr.w clear_memory
    cmpi.l #0x53454741, end_mark.l
    bne.w start
    bsr.w clear_engines
    move.b #0x2, 0x400(a5)
    bsr.w patch_main_loop
    bsr.w patch_midi_channel
    move.w #0x2000, sr
    .global main_loop
main_loop:
    addq.w #0x2, 0x185c(a6)
    addq.w #0x1, 0x1844(a6)
.L_10C6:
    moveq #0, d0
    move.b 0x1842(a6), d0
    cmp.b 0x1840(a6), d0
    beq.w .L_10DA
    bsr.w run_message
    bra.s .L_10C6
.L_10DA:
    bsr.w send_midi_out
.L_10DE:
    move.b 0x4e0.w, d0
    bpl.w .L_1122
    movea.l #0x700, a0
    moveq #7, d7
.L_10EE:
    move.b (a0), d0
    beq.w .L_1114
    move.l (a0), -(a7)
    movem.l d7/a0, -(a7)
    bsr.w run_command
    movem.l (a7)+, d7/a0
    move.l (a7)+, d0
    cmp.l (a0), d0
    beq.s .L_1110
    bset #0x3, 0x416.w
    bra.s .L_1114
.L_1110:
    move.w #0x0, (a0)
.L_1114:
    lea 0x10(a0), a0
    dbra d7, .L_10EE
    andi.b #0x7f, 0x4e0.w
.L_1122:
    move.w 0x420(a5), d0
    add.b d0, d0
    bpl.w main_loop
    move.w #0x4e, 0x418(a5)
    move.w #0x40, 0x422(a5)
    addq.b #0x1, 0x1827(a6)
    bsr.w step_fades
    bsr.w step_slots
    move.b 0x1827(a6), d0
    andi.b #0x1, d0
    bne.w .L_1164
    bsr.w load_effect
    move.b 0x483.w, d0
    cmp.b 0x1831(a6), d0
    beq.w .L_1164
    bsr.w set_mono
.L_1164:
    bsr.w step_engines
.L_1168:
    bsr.w queue_active_sensing
.L_116C:
    bsr.w report_errors
.L_1170:
    bsr.w queue_f4
    bra.w main_loop
