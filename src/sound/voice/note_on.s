/* note_on: CCE's 39CA-3BA9
 * MIDI note on: finds the layers of the channel's voice for the key, a slot for each, and starts them.
 * Level 0 is note off. */
    .global note_on
note_on:
    tst.w d3
    beq.w note_off
    lea note_at_work(pc), a0
    move.b d1, 0x0(a0)
    move.b d2, 0x1(a0)
    move.w d3, 0x2(a0)
    moveq #0, d0
    move.w 0x180a(a6), d6
    move.b (a6,d6.w), d0
    lea 0x1e00(a6), a2
    clr.w d6
    move.b 0x1830(a6), d6
    beq.s .L_3A3C
    movea.l 0x182c(a6), a1
    subq.w #0x1, d6
    andi.w #0x1f, d6
.L_3A00:
    cmp.b (a1), d1
    bne.s .L_3A30
    move.b 0x1(a1), 0x0(a2)
    move.l a1, 0x8(a2)
    sf 0x6(a2)
    move.b 0x11(a1), 0x1(a2)
    clr.w d5
    move.b 0x10(a1), d5
    lsl.w #0x4, d5
    move.w d5, 0x4(a2)
    add.w d5, d5
    add.w d5, 0x4(a2)
    move.w #0x0, 0x2(a2)
.L_3A30:
    lea 0x18(a1), a1
    lea 0x10(a2), a2
    dbra d6, .L_3A00
.L_3A3C:
    move.w 0x180a(a6), d5
    move.l 0x4(a6,d5.w), d6
    beq.w .L_40C6
    movea.l d6, a2
    add.w d0, d0
    adda.w 0x8(a2,d0.w), a2
    lea 0x1900(a6), a1
    moveq #0, d5
    moveq #0, d6
    move.b 0x2(a2), d7
    bmi.w .L_40A4
    andi.w #0x7f, d7
    moveq #4, d0
.L_3A66:
    cmp.b (a2,d0.w), d2
    bcs.s .L_3A82
    cmp.b 0x1(a2,d0.w), d2
    bhi.s .L_3A82
    move.l a2, (a1)
    add.l d0, (a1)+
    move.l d5, (a1)+
    addq.w #0x1, d6
    cmpi.w #0x21, d6
    bcc.w .L_40AC
.L_3A82:
    addq.w #0x1, d5
    addi.w #0x20, d0
    dbra d7, .L_3A66
    move.w d6, 0x1824(a6)
    move.w d6, 0x1828(a6)
    beq.w .L_40BE
    move.w 0x180a(a6), d5
    move.b 0xb(a6,d5.w), 0xc(a6,d5.w)
    move.b 0xa(a6,d5.w), 0xb(a6,d5.w)
    move.b d2, 0xa(a6,d5.w)
    move.b d3, 0xd(a6,d5.w)
    movea.l 0x4(a6,d5.w), a3
    move.l a3, note_at_work + 4.l
    move.b 0x3(a2), 0xe(a6,d5.w)
    move.b (a2), d0
    andi.b #0x70, d0
    move.b d0, 0x1815(a6)
    bne.w .L_40CE
    lea note_count(pc), a2
    addq.w #0x1, (a2)
    move.w 0x1824(a6), d7
    lea 0x1900(a6), a3
    movea.l (a3), a2
    btst #0x7, 0x19(a2)
    beq.w .L_3BE0
    lea 0x1000(a6), a4
    move.w #0x1f, d6
    moveq #0, d4
    moveq #0, d5
.L_3AF4:
    move.w 0x3a(a4), d0
    andi.w #0xffc8, d0
    bne.s .L_3B0C
    addq.w #0x1, d5
    move.w d4, 0x4(a3)
    addq.w #0x8, a3
    cmp.w d5, d7
    beq.w .L_3B26
.L_3B0C:
    addi.w #0x40, d4
    adda.w #0x40, a4
    dbra d6, .L_3AF4
    lea 0x1000(a6), a4
    move.b #0x92, d0
    bsr.w report_note_error
    rts
.L_3B26:
    lea 0x1000(a6), a4
    lea 0x1900(a6), a3
.L_3B2E:
    movem.l a4-a5, -(a7)
    move.w 0x4(a3), d4
    adda.w d4, a4
    lsr.w #0x1, d4
    adda.w d4, a5
    add.w d4, d4
    ori.w #0xff08, 0x3a(a4)
    move.w #0x1000, 0x3c(a4)
    bsr.w set_up_slot
    ori.b #0x1f, 0xb(a5)
    movem.l (a7)+, a4-a5
    addq.w #0x8, a3
    subq.w #0x1, d7
    bne.s .L_3B2E
    move.w 0x1824(a6), d7
    lea 0x1900(a6), a3
.L_3B66:
    movea.l (a3), a2
    move.w 0x4(a3), d4
    move.w d4, d5
    lsr.w #0x1, d5
    move.w 0x10(a2), d0
    move.b 0x1b(a2), d1
    bsr.s modulation_source
    or.w d3, d0
    move.b 0x1c(a2), d1
    bsr.s modulation_source
    lsr.w #0x6, d3
    or.w d3, d0
    move.w d0, 0xe(a5,d5.w)
    move.b (a5,d5.w), d0
    andi.b #0x7, d0
    ori.b #0x18, d0
    move.b d0, (a5,d5.w)
    addq.w #0x8, a3
    subq.w #0x1, d7
    bne.s .L_3B66
    move.b (a5), d0
    ori.b #0x10, d0
    move.b d0, (a5)
    rts
