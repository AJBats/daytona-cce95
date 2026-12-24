/* stream_position: CCE's 5B90-5BCB
 * Where a slot is in its sample, from the chip. Notes a change. */
    .global stream_position
stream_position:
    btst #0x7, (a0)
    bne.w .L_5B9E
    move.b #0x0, (a1)
.L_5B9C:
    rts
.L_5B9E:
    movea.l #0x100408, a2
    move.b (a0), d2
    andi.b #0x1f, d2
    lsl.w #0x8, d2
    lsl.w #0x3, d2
    move.w d2, (a2)
    move.w #0xe, d2
.L_5BB4:
    nop
    dbra d2, .L_5BB4
    move.w (a2), d2
    lsr.w #0x7, d2
    andi.b #0xf, d2
    cmp.b (a1), d2
    beq.s .L_5B9C
    move.b d2, (a1)
    bset d0, d1
    bra.s .L_5B9C
