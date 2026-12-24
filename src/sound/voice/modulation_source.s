/* modulation_source: CCE's 3BAA-3C55
 * The distance in slots to the layer that modulates this one. */
    .global modulation_source
modulation_source:
    move.b d1, d2
    andi.b #0x7f, d1
    lea 0x1900(a6), a0
.L_3BB4:
    cmp.b 0x7(a0), d1
    beq.s .L_3BBE
    addq.w #0x8, a0
    bra.s .L_3BB4
.L_3BBE:
    move.w 0x4(a0), d3
    sub.w d4, d3
    andi.w #0x7c0, d3
    cmpi.w #0x700, d3
    bcs.s .L_3BD2
    addi.w #0x800, d3
.L_3BD2:
    move.b d2, d2
    bpl.s .L_3BDA
    addi.w #0x800, d3
.L_3BDA:
    andi.w #0xfc0, d3
    rts
.L_3BE0:
    lea 0x1000(a6), a4
    move.w #0x1f, d6
    moveq #0, d4
    moveq #-1, d1
    moveq #-1, d2
    move.w note_at_work.l, d5
    move.w 0x1800(a6), d3
.L_3BF8:
    move.w 0x3a(a4), d0
    beq.w .L_3CB6
    andi.w #0xffcc, d0
    bne.s .L_3C08
    move.w d4, d1
.L_3C08:
    cmp.w 0x6(a4), d3
    bne.s .L_3C32
    andi.w #0xffc0, d0
    bne.s .L_3C32
    move.w d4, d2
    move.w 0x3a(a4), d0
    andi.w #0xffc8, d0
    bne.s .L_3C32
    cmp.w 0x2(a4), d5
    bne.s .L_3C2C
    swap d1
    move.w d4, d1
    swap d1
.L_3C2C:
    swap d2
    move.w d4, d2
    swap d2
.L_3C32:
    addi.w #0x40, d4
    adda.w #0x40, a4
    dbra d6, .L_3BF8
    move.w d1, d4
    bpl.s .L_3CB6
    swap d1
    move.w d1, d4
    bpl.s .L_3CB6
    swap d2
    move.w d2, d4
    bpl.s .L_3CB6
    swap d2
    move.w d2, d4
    bmi.s .L_3C62
    bra.s .L_3CB6
