/* command_cd_level: CCE's 22AC-22EF
 * Command 80: the CD's level, left and right. */
    .global command_cd_level
command_cd_level:
    move.b (a0)+, d0
    andi.b #0xe0, d0
    move.b 0x188e(a6), d2
    andi.b #0x1f, d2
    or.b d2, d0
    move.b 0x1831(a6), d1
    bpl.s .L_22C6
    andi.b #0xe0, d0
.L_22C6:
    move.b d0, 0x188e(a6)
    move.b d0, 0x217(a5)
    move.b (a0)+, d0
    andi.b #0xe0, d0
    move.b 0x188f(a6), d2
    andi.b #0x1f, d2
    or.b d2, d0
    move.b d1, d1
    bpl.s .L_22E6
    andi.b #0xe0, d0
.L_22E6:
    move.b d0, 0x188f(a6)
    move.b d0, 0x237(a5)
    rts
