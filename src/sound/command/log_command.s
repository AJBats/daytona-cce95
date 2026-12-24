/* log_command: CCE's 20B0-217D
 * Writes a command as a MIDI message into the output buffer. */
    .global log_command
log_command:
    lea -0x2(a0), a2
    lea error_message + 5(pc), a1
    move.b #0x47, (a1)+
    move.b (a2)+, d0
    move.b (a2)+, d1
    moveq #14, d7
.L_20C2:
    move.b d0, d1
    lsr.b #0x4, d0
    andi.b #0xf, d1
    move.b d0, (a1)+
    move.b d1, (a1)+
    move.b (a2)+, d0
    dbra d7, .L_20C2
    move.b #0xf7, (a1)
    moveq #36, d7
    bra.w .L_1240
.L_20DE:
    cmpi.w #0x20, d7
    bcc.w command_done
    add.w d7, d7
    add.w d7, d7
    movea.l a6, a4
    movem.l a5-a6, -(a7)
    jsr sequence_command_none(pc,d7.w)
    movem.l (a7)+, a5-a6
    rts
    .global command_done
command_done:
    or.w d0, d0
    rts
    .global sequence_command_none
sequence_command_none:
    rts
.L_2100:
    nop
.L_2102:
    jmp command_song(pc)
.L_2106:
    jmp command_stop(pc)
.L_210A:
    jmp command_pause(pc)
.L_210E:
    jmp command_continue(pc)
.L_2112:
    jmp command_level(pc)
.L_2116:
    jmp command_all_off(pc)
.L_211A:
    jmp command_tempo(pc)
.L_211E:
    jmp command_map(pc)
.L_2122:
    jmp command_midi(pc)
.L_2126:
    jmp command_analyser_on(pc)
.L_212A:
    jmp command_analyser_off(pc)
.L_212E:
    jmp command_dsp_off(pc)
.L_2132:
    jmp command_reset(pc)
.L_2136:
    jmp command_sequence_pan(pc)
.L_213A:
    jmp command_done(pc)
.L_213E:
    jmp command_init(pc)
.L_2142:
    jmp command_position(pc)
.L_2146:
    jmp command_filter(pc)
.L_214A:
    jmp command_13(pc)
.L_214E:
    jmp command_tempo_mode(pc)
.L_2152:
    jmp command_tempo_ratio(pc)
.L_2156:
    jmp command_engine(pc)
.L_215A:
    jmp command_done(pc)
.L_215E:
    jmp command_done(pc)
.L_2162:
    jmp command_done(pc)
.L_2166:
    jmp command_done(pc)
.L_216A:
    jmp command_done(pc)
.L_216E:
    jmp command_done(pc)
.L_2172:
    jmp command_done(pc)
.L_2176:
    jmp command_done(pc)
.L_217A:
    jmp command_done(pc)
