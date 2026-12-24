/* set_mono: CCE's 12AA-12B9
 * Takes over byte 0x483: bit 7 is mono. Sets every slot's pan to the middle, for stereo too, after it
 * wrote them back: the pans come back with the next notes. */
    .global set_mono
set_mono:
    move.b d0, 0x1831(a6)
    bmi.s .L_12B4
    bsr.w restore_pans
.L_12B4:
    bsr.w clear_pans
    rts
