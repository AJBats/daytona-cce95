/* patch_main_loop: CCE's 185C-18AD
 * Overwrites calls in the main loop with nops where byte 0x4E1 has a bit clear. The program changes
 * itself here. */
    .global patch_main_loop
patch_main_loop:
    move.l #0x4e714e71, d1
    move.b 0x4e1.w, d0
    bmi.s .L_1870
    lea .L_10DE(pc), a0
    move.l d1, (a0)+
    move.l d1, (a0)+
.L_1870:
    add.b d0, d0
    bmi.s .L_187A
    lea .L_330E(pc), a0
    move.l d1, (a0)
.L_187A:
    add.b d0, d0
    bmi.s .L_1884
    lea .L_203E(pc), a0
    move.l d1, (a0)
.L_1884:
    add.b d0, d0
    bmi.s .L_188E
    lea .L_116C(pc), a0
    move.l d1, (a0)
.L_188E:
    add.b d0, d0
    bmi.s .L_1898
    lea .L_1168(pc), a0
    move.l d1, (a0)
.L_1898:
    add.b d0, d0
    add.b d0, d0
    bmi.s .L_18A4
    lea .L_1170(pc), a0
    move.l d1, (a0)
.L_18A4:
    move.b 0x4e1.w, d0
    andi.b #0x7f, d0
    rts
