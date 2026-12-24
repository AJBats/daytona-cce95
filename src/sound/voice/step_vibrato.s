/* step_vibrato: CCE's 15E4-1689
 * One slot's vibrato: its delay, then a wave that grows to its depth. d5 is the pitch, changed. */
    .global step_vibrato
step_vibrato:
    move.w 0x18(a4), d0
    beq.w .L_15F8
    subq.w #0x4, d0
    bcc.s .L_15F2
    moveq #0, d0
.L_15F2:
    move.w d0, 0x18(a4)
    rts
.L_15F8:
    move.w 0x1c(a4), d0
    subq.w #0x4, d0
    bpl.w .L_1674
    move.w d0, d2
    add.w 0x1a(a4), d0
    move.w d0, 0x1c(a4)
    moveq #0, d1
    move.w 0x1e(a4), d0
    beq.s .L_1626
    subq.w #0x1, d0
    move.w d0, 0x1e(a4)
    move.l 0x10(a4), d1
    neg.l d1
    move.l d1, 0x10(a4)
    neg.l d1
.L_1626:
    move.l 0x14(a4), d6
    move.l 0xc(a4), d0
    addq.w #0x4, d2
    andi.w #0x3, d2
    add.w d2, d2
    jmp .L_163A(pc,d2.w)
.L_163A:
    bra.s .L_165E
.L_163C:
    bra.s .L_1656
.L_163E:
    bra.s .L_164C
.L_1640:
    add.l d6, d0
    add.l d6, d0
    add.l d6, d0
    add.l d1, d6
    neg.l d6
    bra.s .L_1668
.L_164C:
    add.l d6, d0
    add.l d6, d0
    add.l d1, d6
    neg.l d6
    bra.s .L_1666
.L_1656:
    add.l d6, d0
    add.l d1, d6
    neg.l d6
    bra.s .L_1664
.L_165E:
    add.l d1, d6
    neg.l d6
    add.l d6, d0
.L_1664:
    add.l d6, d0
.L_1666:
    add.l d6, d0
.L_1668:
    add.l d6, d0
    move.l d6, 0x14(a4)
    move.l d0, 0xc(a4)
    bra.s .L_1684
.L_1674:
    move.w d0, 0x1c(a4)
    move.l 0x14(a4), d6
    add.l d6, d6
    add.l d6, d6
    add.l d6, 0xc(a4)
.L_1684:
    add.w 0xc(a4), d5
    rts
