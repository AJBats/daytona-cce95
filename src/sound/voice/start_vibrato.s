/* start_vibrato: CCE's 3FC4-4049
 * Sets a slot's vibrato up from the sound file. */
    .global start_vibrato
start_vibrato:
    lea square_table(pc), a0
    moveq #0, d6
    move.l d6, 0xc(a4)
    movea.l note_at_work + 4.l, a1
    move.w 0x6(a1), d6
    adda.l d6, a1
    moveq #0, d2
    move.b 0x1f(a2), d2
    add.w d2, d2
    add.w d2, d2
    adda.w d2, a1
    moveq #0, d0
    move.b (a1)+, d0
    add.w d0, d0
    move.w (a0,d0.w), d0
    lsr.w #0x2, d0
    move.w d0, 0x18(a4)
    moveq #0, d0
    move.b (a1)+, d0
    add.w d0, d0
    move.w (a0,d0.w), d6
    swap d6
    clr.w d6
    lsr.l #0x8, d6
    move.l d6, 0x10(a4)
    moveq #0, d0
    move.b (a1)+, d0
    add.w d0, d0
    move.w (a0,d0.w), d2
    lsr.w #0x4, d2
    move.w d2, 0x1a(a4)
    moveq #0, d0
    move.b (a1), d0
    add.w d0, d0
    move.w (a0,d0.w), d0
    lsr.w #0x6, d0
    bne.w .L_4030
    lsr.w #0x1, d2
    bra.w .L_4034
.L_4030:
    add.w d0, d0
    subq.w #0x1, d0
.L_4034:
    move.w d2, 0x1c(a4)
    move.w d0, 0x1e(a4)
    move.l 0x10(a4), 0x14(a4)
    bset #0x5, 0x0(a4)
    rts
