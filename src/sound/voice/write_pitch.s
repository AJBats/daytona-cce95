/* write_pitch: CCE's 3F4C-3FC3
 * Writes a slot's pitch: key, fine tuning and the bend, by tables of octaves and of steps between
 * keys. */
    .global write_pitch
write_pitch:
    moveq #0, d6
    moveq #0, d2
    move.b 0x1a(a2), d6
    ext.w d6
    add.w d6, d5
    move.w d5, d6
    lsr.w #0x8, d6
    move.b 0x3(a4), d2
    add.w d2, d6
    addi.w #0x60, d6
    move.b 0x19(a2), d2
    andi.w #0x7f, d2
    sub.w d2, d6
    andi.w #0xff, d6
    lea octave_table(pc), a2
    move.b (a2,d6.w), d6
    lsl.w #0x7, d6
    move.w d6, d2
    andi.w #0x7800, d6
    add.w d2, d2
    move.b d5, d2
    andi.w #0xffe, d2
    lsr.w #0x1, d2
    lea step_table(pc), a2
    moveq #0, d5
    move.b (a2,d2.w), d5
    cmpi.w #0x1ef, d2
    bcs.s .L_3FB6
    cmpi.w #0x383, d2
    bcs.s .L_3FB2
    cmpi.w #0x4d9, d2
    bcs.s .L_3FAE
    addi.w #0x100, d5
.L_3FAE:
    addi.w #0x100, d5
.L_3FB2:
    addi.w #0x100, d5
.L_3FB6:
    or.w d5, d6
    cmp.w 0x10(a5), d6
    beq.s .L_3FC2
    move.w d6, 0x10(a5)
.L_3FC2:
    rts
