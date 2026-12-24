/* step_sequence: CCE's 54C0-56FD
 * A step of one sequence: the tempo, and every event that is due. */
    .global step_sequence
step_sequence:
    move.b (a6), d0
    bpl.w .L_56E0
    add.b d0, d0
    bmi.w .L_56E0
    move.w 0x4a(a6), d0
    cmpi.w #0x8000, d0
    beq.w .L_56B4
    move.l 0x14(a6), d0
    sub.l d0, 0x1c(a6)
    bcc.w .L_55B0
    moveq #3, d0
    clr.l d1
    move.b 0x1(a6), d1
    movem.l a4-a6, -(a7)
    bsr.w read_song
    movem.l (a7)+, a4-a6
    move.b d0, d0
    beq.w .L_550E
    cmpi.b #0x2, d0
    bcs.w .L_55B0
    beq.w .L_550E
    bra.w .L_56E2
.L_550E:
    cmpi.l #0x30d40, d2
    bcs.w .L_56EA
    cmpi.l #0x16e361, d2
    bcc.w .L_56EA
    move.l d1, 0xc(a6)
    lsl.l #0x8, d1
    move.l d1, 0x1c(a6)
    tst.b 0x21(a6)
    beq.w .L_5590
    bpl.w .L_55B0
    move.w 0x6(a6), d0
    divu d0, d2
    move.l #0x7d000, d0
    divu d2, d0
    andi.l #0xffff, d0
    move.l d0, 0x30(a6)
    move.w 0x36(a6), d2
    tst.w d2
    bpl.w .L_557A
    neg.w d2
    addi.w #0x1000, d2
    move.l 0x30(a6), d7
    move.w #0x1000, d6
    mulu d6, d7
    divu d2, d7
    andi.l #0xffff, d7
    move.l d7, 0x14(a6)
    bra.w .L_55B0
.L_557A:
    addi.w #0x1000, d2
    move.l 0x30(a6), d7
    mulu d2, d7
    lsr.l #0x8, d7
    lsr.l #0x4, d7
    move.l d7, 0x14(a6)
    bra.w .L_55B0
.L_5590:
    move.l d2, 0x8(a6)
    move.w 0x6(a6), d0
    divu d0, d2
    move.l #0x7d000, d0
    divu d2, d0
    andi.l #0xffff, d0
    move.l d0, 0x14(a6)
    move.l d0, 0x30(a6)
.L_55B0:
    subq.b #0x1, 0x34(a6)
    bcc.w .L_55C4
    move.b #0x31, 0x34(a6)
    movea.l 0x38(a6), a0
    addq.w #0x1, (a0)
.L_55C4:
    btst #0x0, (a6)
    bne.w .L_56E0
    move.l 0x14(a6), d0
    sub.l d0, 0x18(a6)
    beq.w .L_55DC
    bcc.w .L_56E0
.L_55DC:
    move.b 0x2d(a6), d0
    move.b 0x2e(a6), d1
    move.b 0x2f(a6), d2
    move.b 0x2c(a6), d3
    bsr.w send_message
    cmpi.b #0x90, d0
    bne.w .L_560C
    move.b 0x2d(a6), d0
    move.l 0x28(a6), d4
    add.l 0x18(a6), d4
    bsr.w keep_note
    addq.b #0x1, 0x20(a6)
.L_560C:
    moveq #0, d0
    clr.l d1
    move.b 0x1(a6), d1
    movem.l a4-a6, -(a7)
    bsr.w read_song
    movem.l (a7)+, a4-a6
    cmpi.b #0x0, d0
    beq.w .L_5644
    cmpi.b #0x1, d0
    beq.w .L_5634
    bra.w .L_56E2
.L_5634:
    bset #0x0, (a6)
    tst.b 0x20(a6)
    beq.w .L_56C8
    bra.w .L_56E0
.L_5644:
    andi.b #0xf0, d3
    move.b d3, 0x2d(a6)
    move.b d4, 0x2f(a6)
    swap d4
    move.b d4, 0x2e(a6)
    lsr.w #0x8, d0
    move.w d0, d3
    andi.b #0xf, d0
    or.b d0, 0x2d(a6)
    lsr.w #0x4, d3
    andi.b #0x1, d3
    move.b d3, 0x2c(a6)
    lsl.l #0x8, d2
    move.l d2, 0x28(a6)
    lsl.l #0x8, d1
    add.l d1, 0x18(a6)
    beq.w .L_5680
    bpl.w .L_56E0
.L_5680:
    move.b 0x2d(a6), d0
    move.b 0x2e(a6), d1
    move.b 0x2f(a6), d2
    move.b 0x2c(a6), d3
    bsr.w send_message
    cmpi.b #0x90, d0
    bne.w .L_56B0
    move.b 0x2d(a6), d0
    move.l 0x28(a6), d4
    add.l 0x18(a6), d4
    bsr.w keep_note
    addq.b #0x1, 0x20(a6)
.L_56B0:
    bra.w .L_560C
.L_56B4:
    clr.w 0x40(a6)
    clr.w 0x42(a6)
    clr.w 0x44(a6)
    clr.w 0x46(a6)
    clr.w 0x48(a6)
.L_56C8:
    move.b #0x0, 0x3(a6)
.L_56CE:
    move.b #0x0, 0x2(a6)
    move.b #0x0, (a6)
    bsr.w report_state
    clr.w 0x4a(a6)
.L_56E0:
    rts
.L_56E2:
    move.b d0, 0x3(a6)
    bra.w .L_56F4
.L_56EA:
    move.b #0x83, 0x3(a6)
    bra.w .L_56F4
.L_56F4:
    move.b #0x1, d7
    bsr.w end_notes
    bra.s .L_56CE
