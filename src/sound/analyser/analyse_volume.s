/* analyse_volume: CCE's 576C-57D1
 * Every eighth time: the output's level, left and right, and the DSP's bands, to 0x790. */
    .global analyse_volume
analyse_volume:
    subq.b #0x1, 0x3(a4)
    bcc.w .L_57D0
    move.b #0x7, 0x3(a4)
    movea.w #0x700, a2
    movea.l #0x100ee0, a0
    lea 0x90(a2), a1
    bsr.w smooth
    movea.l #0x100ee2, a0
    lea 0x92(a2), a1
    bsr.w smooth
    movea.l #0x100ed2, a0
    lea 0x94(a2), a1
    bsr.w smooth
    move.w d0, 0x96(a2)
    movea.l #0x100ed4, a0
    lea 0x98(a2), a1
    bsr.w smooth
    move.w d0, 0x9a(a2)
    movea.l #0x100ed6, a0
    lea 0x9c(a2), a1
    bsr.w smooth
    move.w d0, 0x9e(a2)
.L_57D0:
    rts
