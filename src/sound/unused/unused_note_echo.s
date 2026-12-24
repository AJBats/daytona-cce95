/* unused_note_echo: CCE's 40E4-4101
 * Notes a key and its strength at 0x680. Nothing leads to it. */
    .global unused_note_echo
unused_note_echo:
    move.w 0x1800(a6), d6
    cmpi.w #0xe00, d6
    bne.s .L_4100
    lea 0x680.w, a0
    move.w d1, d6
    add.w d6, d6
    add.w d6, d6
    move.b d2, 0x1(a0,d6.w)
    move.b d3, 0x2(a0,d6.w)
.L_4100:
    rts
