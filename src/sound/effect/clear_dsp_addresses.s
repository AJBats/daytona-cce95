/* clear_dsp_addresses: CCE's 4464-446B
 * Clears the DSP's addresses. */
    .global clear_dsp_addresses
clear_dsp_addresses:
    lea 0x780(a5), a1
    moveq #31, d7
    bra.s .L_447A
