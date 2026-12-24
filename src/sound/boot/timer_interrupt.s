/* timer_interrupt: CCE's 178A-185B
 * The timer's interrupt: steps the sequences, and looks at one slot in turn for a voice that has
 * ended. */
    .global timer_interrupt
timer_interrupt:
    movem.l d0-d7/a0-a6, -(a7)
    lea 0x100000.l, a5
    lea 0x7000.w, a6
    move.w #0x1d4, 0x41a(a5)
    move.w #0xc0, 0x422(a5)
    addi.w #0xc0, 0x181a(a6)
    addi.w #0xda, 0x183c(a6)
    addq.w #0x1, 0x1838(a6)
    bsr.w step_sequences
    movea.l #0x100408, a0
    movea.l #0x8000, a1
    movea.w #0x7f0, a2
    movea.w #0x7c0, a3
    movea.l #0x10000b, a5
    moveq #0, d0
    moveq #0, d1
    moveq #0, d2
    move.w (a2), d1
    add.w d1, d1
    add.w d1, d1
    add.w d1, d1
    add.w d1, d1
    add.w d1, d1
    adda.w d1, a5
    add.w d1, d1
    adda.w d1, a1
    /* == Ultimate: tyre sounds. CCE tested bits 6 and 7 of 0x3a(a1) here. == */
    bsr.w slot_in_use
    bne.s .L_1826
    move.b 0x1(a0), d0
    eori.w #0x1c, d0
    lsr.w #0x2, d0
    andi.w #0x6, d0
    move.w 0x3a(a1), d1
    andi.w #0xff08, d1
    or.w d1, d0
    tst.b d0
    beq.s .L_1820
    btst #0x3, d0
    bne.s .L_1822
    subq.w #0x1, 0x3c(a1)
    bne.s .L_1822
    ori.b #0x1f, (a5)
.L_1820:
    moveq #0, d0
.L_1822:
    move.w d0, 0x3a(a1)
.L_1826:
    move.w (a2), d1
    addq.w #0x1, d1
    andi.w #0x1f, d1
    cmpi.w #0x18, d1
    bcc.s .L_1836
    bra.s .L_1838
.L_1836:
    moveq #0, d1
.L_1838:
    move.w d1, (a2)
    add.w d1, d1
    add.w d1, d1
    add.w d1, d1
    move.b d1, (a0)
    movea.l #0x803a, a1
    moveq #31, d7
.L_184A:
    move.w (a1), d0
    move.b d0, (a3)+
    adda.w #0x40, a1
    dbra d7, .L_184A
    movem.l (a7)+, d0-d7/a0-a6
    rte
