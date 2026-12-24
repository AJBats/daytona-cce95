/* clear_dsp_memory: CCE's 4474-4483
 * Clears the DSP's own memory. */
    .global clear_dsp_memory
clear_dsp_memory:
    lea 0xc00(a5), a1
    moveq #127, d7
.L_447A:
    moveq #0, d0
.L_447C:
    move.l d0, (a1)+
    dbra d7, .L_447C
    rts
