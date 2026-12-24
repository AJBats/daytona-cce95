/* clear_dsp_coefficients: CCE's 446C-4473
 * Clears the DSP's coefficients. */
    .global clear_dsp_coefficients
clear_dsp_coefficients:
    lea 0x700(a5), a1
    moveq #31, d7
    bra.s .L_447A
