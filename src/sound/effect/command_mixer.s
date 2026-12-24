/* command_mixer: CCE's 1D12-1D2D
 * Command 87: sets the 18 effect returns from a mixer table of a tone bank. */
    .global command_mixer
command_mixer:
    move.b (a0)+, d0
    move.b (a0)+, d3
    andi.w #0x7f, d3
    move.w d3, 0x1848(a6)
    jsr find_tone_bank(pc)
    bcs.w .L_1D72
    move.l d2, 0x184c(a6)
    jmp .L_1D90(pc)
