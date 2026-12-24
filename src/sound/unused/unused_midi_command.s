/* unused_midi_command: CCE's 32B0-32F3
 * Exclusive message: a command like the main program's. */
    .global unused_midi_command
unused_midi_command:
    lea unused_command_bytes(pc), a1
    move.b (a0)+, d0
    move.b (a0)+, d1
    lsl.b #0x4, d0
    andi.b #0xf, d1
    or.b d1, d0
    move.b d0, (a1)+
    move.b #0x0, (a1)+
    moveq #13, d7
.L_32C8:
    move.b (a0)+, d0
    move.b (a0)+, d1
    lsl.b #0x4, d0
    andi.b #0xf, d1
    or.b d1, d0
    move.b d0, (a1)+
    dbra d7, .L_32C8
    lea unused_command_bytes(pc), a0
    move.b (a0), d0
    bra.w run_command
    .global unused_command_bytes
unused_command_bytes:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
