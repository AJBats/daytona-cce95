/* clear_effect_memory: CCE's 5880-58FF
 * Clears the effects and waits until they're silent. */
    .global clear_effect_memory
clear_effect_memory:
    movem.l d0-d7/a0-a6, -(a7)
    moveq #127, d7
    moveq #0, d1
    movea.l #0x100800, a0
.L_588E:
    move.l d1, (a0)+
    move.l d1, (a0)+
    dbra d7, .L_588E
    moveq #64, d5
    move.w #0xfffe, d7
    movea.l #0x7000, a6
.L_58A2:
    moveq #31, d6
.L_58A4:
    lea 0x1000(a6), a4
    moveq #0, d1
    move.w 0x3a(a4), d0
    andi.w #0xf, d0
    or.w d0, d1
    adda.w d5, a4
    dbra d6, .L_58A4
    tst.w d1
    beq.s .L_58C2
    dbra d7, .L_58A2
.L_58C2:
    move.w #0xfff, d7
    move.w #0x8000, d4
.L_58CA:
    movea.l #0x100ec0, a0
    moveq #15, d6
    moveq #0, d5
.L_58D4:
    move.w (a0), d0
    beq.s .L_58EC
    or.w d0, d5
    moveq #1, d1
    moveq #0, d2
    sub.w d4, d0
    addx.w d2, d2
    add.w d2, d2
    sub.w d2, d1
    add.w d4, d0
    add.w d1, d0
    move.w d0, (a0)
.L_58EC:
    addq.w #0x2, a0
    dbra d6, .L_58D4
    tst.w d5
    beq.s .L_58FA
    dbra d7, .L_58CA
.L_58FA:
    movem.l (a7)+, d0-d7/a0-a6
    rts
