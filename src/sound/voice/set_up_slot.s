/* set_up_slot: CCE's 3D08-3F4B
 * Sets a slot up for a layer: the sample, envelope, level by the key's strength, pan, pitch. */
    .global set_up_slot
set_up_slot:
    move.w note_count.l, d0
    move.w d0, 0x3e(a4)
    move.b (a5), d5
    andi.b #0x7, d5
    ori.b #0x10, d5
    move.b d5, (a5)
    move.w 0x1800(a6), 0x6(a4)
    move.w note_at_work.l, d1
    move.w note_at_work + 2.l, d3
    move.w d1, 0x2(a4)
    move.b d3, 0x1(a4)
    movea.l (a3), a2
    move.w 0x10(a2), d6
    move.l a2, 0x8(a4)
    move.l note_at_work + 4.l, d5
    add.l 0x2(a2), d5
    move.l d5, (a5)
    move.w d6, 0xe(a5)
    move.l 0x6(a2), 0x4(a5)
    move.l 0xa(a2), 0x8(a5)
    move.b 0xe(a2), d6
    move.w 0x14(a2), d5
    move.b d6, 0xc(a5)
    bpl.s .L_3D70
    andi.w #0xff18, d5
.L_3D70:
    move.w d5, 0x12(a5)
    move.w 0x16(a2), 0x14(a5)
    move.b 0x18(a2), d6
    move.b 0x1831(a6), d5
    bpl.s .L_3D8A
    andi.b #0xe0, d6
    bra.s .L_3DA6
.L_3D8A:
    move.w 0x180a(a6), d5
    move.b 0x1(a6,d5.w), d5
    btst #0x6, d5
    bne.s .L_3D9C
    move.b d5, d5
    bpl.s .L_3DA6
.L_3D9C:
    andi.b #0x1f, d5
    andi.b #0xe0, d6
    or.b d5, d6
.L_3DA6:
    cmp.b 0x16(a5), d6
    beq.s .L_3DB0
    move.b d6, 0x16(a5)
.L_3DB0:
    move.b d6, 0x4(a4)
    clr.w d6
    btst #0x5, 0x2(a2)
    bne.s .L_3DE0
    move.b 0x17(a2), d6
    andi.b #0x7, d6
    bne.s .L_3DE0
    move.b 0x18(a2), d6
    andi.b #0xe0, d6
    bne.s .L_3DE0
    move.b 0xf(a2), d6
    bclr #0x0, 0x5(a4)
    bra.w .L_3F00
.L_3DE0:
    bset #0x0, 0x5(a4)
    move.b 0x1(a4), d6
    movea.l note_at_work + 4.l, a1
    adda.w 0x2(a1), a1
    moveq #0, d5
    move.b 0x1d(a2), d5
    add.w d5, d5
    adda.l d5, a1
    add.w d5, d5
    add.w d5, d5
    adda.l d5, a1
    moveq #0, d1
    moveq #0, d2
    move.b (a1)+, d3
    cmp.b (a1), d6
    bls.s .L_3E28
    move.b (a1)+, d1
    move.b (a1)+, d2
    move.b (a1)+, d3
    cmp.b (a1), d6
    bls.s .L_3E28
    move.b (a1)+, d1
    move.b (a1)+, d2
    move.b (a1)+, d3
    cmp.b (a1), d6
    bls.s .L_3E28
    move.b (a1)+, d1
    move.b (a1)+, d2
    move.b (a1)+, d3
.L_3E28:
    sub.b d1, d6
    move.b d3, d1
    andi.w #0x7, d1
    add.w d1, d1
    lsr.b #0x4, d3
    jmp .L_3E38(pc,d1.w)
.L_3E38:
    bra.s .L_3E48
.L_3E3A:
    bra.s .L_3E54
.L_3E3C:
    bra.s .L_3E4A
.L_3E3E:
    bra.s .L_3E88
.L_3E40:
    bra.s .L_3E48
.L_3E42:
    bra.s .L_3E8E
.L_3E44:
    bra.s .L_3E4E
.L_3E46:
    bra.s .L_3E70
.L_3E48:
    moveq #0, d6
.L_3E4A:
    add.b d2, d6
    bra.s .L_3E94
.L_3E4E:
    sub.b d2, d6
    neg.b d6
    bra.s .L_3E94
.L_3E54:
    bcs.s .L_3E5C
    lsl.b d3, d6
    add.b d2, d6
    bra.s .L_3E94
.L_3E5C:
    andi.w #0x7f, d6
    lsl.w #0x2, d6
    move.w d6, d1
    add.w d1, d6
    add.w d1, d6
    lsl.w d3, d6
    lsr.w #0x3, d6
    add.b d2, d6
    bra.s .L_3E94
.L_3E70:
    bcs.s .L_3E76
    lsl.b d3, d6
    bra.s .L_3E90
.L_3E76:
    andi.w #0x7f, d6
    lsl.w #0x2, d6
    move.w d6, d1
    add.w d1, d6
    add.w d1, d6
    lsl.w d3, d6
    lsr.w #0x3, d6
    bra.s .L_3E90
.L_3E88:
    lsr.b d3, d6
    add.b d2, d6
    bra.s .L_3E94
.L_3E8E:
    lsr.b d3, d6
.L_3E90:
    sub.b d2, d6
    neg.b d6
.L_3E94:
    bpl.s .L_3EA0
    moveq #0, d2
    add.b d6, d6
    bmi.s .L_3E9E
    moveq #127, d2
.L_3E9E:
    move.w d2, d6
.L_3EA0:
    move.w 0x180a(a6), d1
    andi.w #0x7f, d6
    bne.s .L_3EAC
    addq.w #0x1, d6
.L_3EAC:
    moveq #0, d5
    move.b 0xf(a2), d5
    not.b d5
    move.b 0xe(a6,d1.w), d3
    beq.s .L_3ECA
    ext.w d3
    add.w d3, d5
    bmi.w .L_40B4
    cmpi.w #0x100, d5
    bcc.w .L_40B4
.L_3ECA:
    mulu d5, d6
    lsr.w #0x8, d6
    move.w d6, 0x36(a4)
    move.w 0x10(a6,d1.w), d5
    mulu d5, d6
    lsr.w #0x6, d6
    move.w d6, 0x1a(a6,d1.w)
    movea.l 0x1c(a6,d1.w), a1
    move.w 0x48(a1), d5
    eori.w #0x80, d5
    beq.s .L_3EFE
    ext.w d5
    add.w d5, d6
    bmi.s .L_3EFA
    cmpi.w #0x100, d6
    bcc.s .L_3EFA
    bra.s .L_3EFE
.L_3EFA:
    tst.w d6
    spl d6
.L_3EFE:
    not.b d6
.L_3F00:
    cmp.b 0xd(a5), d6
    beq.s .L_3F0A
    move.b d6, 0xd(a5)
.L_3F0A:
    bclr #0x5, 0x0(a4)
    btst #0x6, 0x2(a2)
    beq.s .L_3F1C
    bsr.w start_vibrato
.L_3F1C:
    moveq #0, d5
    bclr #0x6, 0x0(a4)
    btst #0x7, 0x2(a2)
    beq.s .L_3F30
    bsr.w start_pitch_envelope
.L_3F30:
    moveq #0, d0
    move.b 0x2(a4), d0
    lsl.w #0x5, d0
    or.w 0x6(a4), d0
    add.w 0x8(a6,d0.w), d5
    bsr.w write_pitch
    bclr #0x7, 0x12(a5)
    rts
