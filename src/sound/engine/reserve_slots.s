/* reserve_slots: CCE's 1CB0-1D11
 * After a new sound map: keeps slots for the engine and lists the layers of tone bank
 * 0. */
    .global reserve_slots
reserve_slots:
    lea 0x1000(a6), a3
    /* == Ultimate: tyre sounds. CCE always took the last 8. == */
    bsr.w reserved_slots
.L_1CBA:
    bset #0x7, 0x0(a3)
    bset #0x6, 0x3a(a3)
    lea 0x40(a3), a3
    dbra d7, .L_1CBA
    moveq #0, d0
    bsr.w find_tone_bank
    bcs.w .L_1D0A
    movea.l d2, a0
    adda.w 0x8(a0), a0
    moveq #0, d7
    move.b 0x2(a0), d7
    subq.w #0x1, d7
    addq.l #0x4, a0
    move.l a0, d1
    movea.l #0x7f000, a2
.L_1CF0:
    move.l d1, (a2)
    lea 0x80(a2), a2
    addi.l #0x20, d1
    dbra d7, .L_1CF0
    movea.w #0x6ff0, a0
    moveq #0, d0
    move.l d0, (a0)+
    move.l d0, (a0)+
.L_1D0A:
    rts
.L_1D0C:
    moveq #0, d0
    move.l d0, (a3)
    rts
