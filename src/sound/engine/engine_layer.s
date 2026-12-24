/* engine_layer: CCE's 19AA-1A29
 * One layer of the engine: updates its pitch and level, or sets the slot up first if it's silent. Our code
 * in tone bank 0 calls it too. */
    .global engine_layer
engine_layer:
    tst.b (a0)
    beq.s .L_19BA
    bsr.w engine_pitch_and_level
    bra.w .L_1A28
.L_19BA:
    movea.l (a2), a4
    addq.l #0x2, a4
    move.l (a4)+, d0
    andi.l #0x7ffffff, d0
    add.l 0x18(a3), d0
    move.l d0, (a5,d4.w)
    move.l (a4)+, 0x4(a5,d4.w)
    move.l (a4)+, 0x8(a5,d4.w)
    addq.l #0x6, a4
    st 0xd(a5,d4.w)
    move.l (a4)+, 0x12(a5,d4.w)
    move.w (a4), d0
    move.w 0x6ffe.w, d1
    cmpi.w #0x4, d1
    bcc.s .L_1A0A
    cmpi.w #0x380, d4
    bcs.s .L_19FA
    move.w 0x7f782.l, d1
    bra.s .L_1A00
.L_19FA:
    move.w 0x7f780.l, d1
.L_1A00:
    andi.w #0xe0ff, d0
    andi.w #0x1f00, d1
    or.w d1, d0
.L_1A0A:
    /* == Ultimate: tyre sounds. CCE wrote d0 to 0x16(a5,d4.w) here, both bytes. == */
    bsr.w write_direct_level
    bsr.w engine_pitch_and_level
    st 0x6ffc.w
    st (a0)
    move.b (a5,d4.w), d0
    ori.b #0x18, d0
    move.b d0, (a5,d4.w)
.L_1A28:
    rts
