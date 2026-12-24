/* command_test: CCE's 279E-27D7
 * Command 89: the hardware tests. */
    .global command_test
command_test:
    move.b (a0)+, d0
    cmpi.b #0x8, d0
    bcc.w command_done
    andi.w #0x7, d0
    add.w d0, d0
    add.w d0, d0
    jsr test_table(pc,d0.w)
    bra.w command_done
    .global test_table
test_table:
    jmp test_memory_4(pc)
.L_27BC:
    jmp test_memory_8(pc)
.L_27C0:
    jmp test_midi(pc)
.L_27C4:
    jmp test_tone_both(pc)
.L_27C8:
    jmp test_tone_left(pc)
.L_27CC:
    jmp test_tone_right(pc)
.L_27D0:
    jmp command_done(pc)
.L_27D4:
    jmp command_done(pc)
