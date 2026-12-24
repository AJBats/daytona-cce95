/* command_cd_pan: CCE's 22F0-2333
 * Command 81: the CD's pan, left and right. */
    .global command_cd_pan
command_cd_pan:
    move.b (a0)+, d0
    andi.b #0x1f, d0
    move.b 0x188e(a6), d2
    andi.b #0xe0, d2
    or.b d2, d0
    move.b 0x1831(a6), d1
    bpl.s .L_230A
    andi.b #0xe0, d0
.L_230A:
    move.b d0, 0x188e(a6)
    move.b d0, 0x217(a5)
    move.b (a0)+, d0
    andi.b #0x1f, d0
    move.b 0x188f(a6), d2
    andi.b #0xe0, d2
    or.b d2, d0
    move.b d1, d1
    bpl.s .L_232A
    andi.b #0xe0, d0
.L_232A:
    move.b d0, 0x188f(a6)
    move.b d0, 0x237(a5)
    rts
