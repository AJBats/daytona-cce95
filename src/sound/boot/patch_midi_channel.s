/* patch_midi_channel: CCE's 18AE-18EF
 * Checks four bytes after itself, and writes the number at 0x4E2 into the instruction in queue_message
 * that makes up a status byte. */
    .global patch_midi_channel
patch_midi_channel:
    lea patch_check(pc), a0
    cmpi.b #0xd, (a0)+
    bne.w .L_18D2
    cmpi.b #0xa, (a0)+
    bne.w .L_18D2
    cmpi.b #0xd, (a0)+
    bne.w .L_18D2
    cmpi.b #0xa, (a0)+
    beq.w .L_18D8
.L_18D2:
    bset #0x4, 0x421.w
.L_18D8:
    move.b 0x4e2.w, d0
    subq.b #0x1, d0
    andi.w #0x7, d0
    lsl.b #0x5, d0
    move.b d0, queue_status + 3.l
    rts
    .global patch_check
patch_check:
    .2byte 0x0D0A, 0x0D0A
