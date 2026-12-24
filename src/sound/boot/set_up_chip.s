/* set_up_chip: CCE's 4356-43B7
 * Sets the sound chip up: memory size, all slots and the DSP clear, timers and interrupts. */
    .global set_up_chip
set_up_chip:
    move.b #0x2, 0x400(a5)
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    jsr clear_dsp_program(pc)
    jsr clear_dsp_addresses(pc)
    jsr clear_dsp_coefficients(pc)
    jsr clear_dsp_memory(pc)
    jsr clear_slots(pc)
    jsr silence_slots(pc)
    jsr turn_slots_off(pc)
    move.b #0xf, 0x401(a5)
    move.w #0xf, 0x7f6.w
    lea chip_registers(pc), a0
    move.w (a0)+, d0
    adda.w d0, a5
    move.w (a0)+, d7
.L_439E:
    move.b (a0)+, (a5)+
    dbra d7, .L_439E
    lea 0x100000.l, a5
    move.w #0x4e, 0x418(a5)
    move.w #0x40, 0x422(a5)
    rts
