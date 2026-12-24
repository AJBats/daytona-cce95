/* clear_dsp_program: CCE's 445A-4463
 * Clears the DSP's program. */
    .global clear_dsp_program
clear_dsp_program:
    lea 0x800(a5), a1
    move.w #0xff, d7
    bra.s .L_447A
