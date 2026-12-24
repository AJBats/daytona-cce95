/* midi_pitch_bend: CCE's 38D6-3973
 * MIDI pitch bend, by the range of the channel's voice. */
    .global midi_pitch_bend
midi_pitch_bend:
    andi.w #0x7f, d2
    andi.w #0x7f, d3
    lsl.w #0x7, d3
    or.w d3, d2
    subi.w #0x2000, d2
    move.w d1, d4
    lsl.w #0x5, d4
    add.w 0x1800(a6), d4
    move.b (a6,d4.w), d0
    movea.l 0x4(a6,d4.w), a2
    add.w d0, d0
    move.w 0x8(a2,d0.w), d0
    move.b (a2,d0.w), d0
    andi.w #0xf, d0
    add.w d0, d0
    add.w d0, d0
    jmp .L_390C(pc,d0.w)
.L_390C:
    clr.w d2
    bra.s .L_3966
.L_3910:
    asr.w #0x5, d2
    bra.s .L_3966
.L_3914:
    asr.w #0x4, d2
    bra.s .L_3966
.L_3918:
    asr.w #0x4, d2
    bra.s .L_3942
.L_391C:
    asr.w #0x3, d2
    bra.s .L_3966
.L_3920:
    asr.w #0x3, d2
    bra.s .L_3954
.L_3924:
    asr.w #0x3, d2
    bra.s .L_3942
.L_3928:
    asr.w #0x3, d2
    bra.s .L_395A
.L_392C:
    asr.w #0x2, d2
    bra.s .L_3966
.L_3930:
    asr.w #0x2, d2
    bra.s .L_394E
.L_3934:
    asr.w #0x2, d2
    bra.s .L_3954
.L_3938:
    asr.w #0x2, d2
    bra.s .L_3948
.L_393C:
    asr.w #0x2, d2
    bra.s .L_3942
.L_3940:
    asr.w #0x1, d2
.L_3942:
    move.w d2, d3
    moveq #1, d4
    bra.s .L_3962
.L_3948:
    move.w d2, d3
    asr.w #0x2, d3
    bra.s .L_395E
.L_394E:
    move.w d2, d3
    moveq #3, d4
    bra.s .L_3962
.L_3954:
    move.w d2, d3
    moveq #2, d4
    bra.s .L_3962
.L_395A:
    move.w d2, d3
    asr.w #0x1, d3
.L_395E:
    add.w d3, d2
    moveq #1, d4
.L_3962:
    asr.w d4, d3
    add.w d3, d2
.L_3966:
    move.w 0x1800(a6), d3
    lsl.w #0x5, d1
    add.w d1, d3
    move.w d2, 0x8(a6,d3.w)
    rts
