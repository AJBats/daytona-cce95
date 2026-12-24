/* run_command: CCE's 1FF0-20AF
 * Runs a command of the main program from one of the eight places at 0x700: the first byte is the
 * number, the rest its values. Writes it to the log at 0x800 too. */
    .global run_command
run_command:
    addq.l #0x2, a0
    movem.l d0, -(a7)
    move.w 0x183a(a6), d0
    lea 0x800.w, a1
    andi.w #0x7f0, d0
    adda.w d0, a1
    move.w -0x2(a0), (a1)+
    move.l 0x0(a0), (a1)+
    move.l 0x4(a0), (a1)+
    move.l 0x8(a0), (a1)+
    addi.w #0x10, d0
    move.w d0, 0x183a(a6)
    move.w d0, 0x41a.w
    move.w 0x1838(a6), (a1)
    move.w #0x0, 0x1838(a6)
    andi.w #0x7f0, d0
    lea 0x800.w, a1
    adda.w d0, a1
    moveq #-1, d0
    move.l d0, (a1)+
    move.l d0, (a1)+
    move.l d0, (a1)+
    move.l d0, (a1)+
.L_203E:
    bsr.w log_command
    movem.l (a7)+, d0
    move.w d0, d7
    andi.w #0xff, d7
    move.b d7, d7
    bpl.w .L_20DE
    cmpi.w #0x91, d7
    bcc.w command_done
    andi.w #0xf, d7
    add.w d7, d7
    add.w d7, d7
    jsr sound_commands(pc,d7.w)
    bra.w command_done
    .global sound_commands
sound_commands:
    jmp command_cd_level(pc)
.L_206E:
    jmp command_cd_pan(pc)
.L_2072:
    jmp command_volume(pc)
.L_2076:
    jmp command_effect(pc)
.L_207A:
    jmp command_84(pc)
.L_207E:
    jmp command_stream_on(pc)
.L_2082:
    jmp command_stream_off(pc)
.L_2086:
    jmp command_mixer(pc)
.L_208A:
    jmp command_effect_return(pc)
.L_208E:
    jmp command_test(pc)
.L_2092:
    jmp command_stream_change(pc)
.L_2096:
    jmp command_done.l
.L_209C:
    jmp command_done.l
.L_20A2:
    jmp command_done.l
.L_20A8:
    jmp command_done(pc)
.L_20AC:
    jmp command_done(pc)
