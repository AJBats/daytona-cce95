/* read_song: CCE's 5BF4-5FE7
 * Reads the next event of a song: notes, controllers, references to other parts, loops, waits, the
 * end. Also its start and its tempo track. */
    .global read_song
read_song:
    lsl.w #0x5, d1
    lea song_readers(pc,d1.w), a1
    add.w d0, d0
    bne.w .L_5F62
.L_5C00:
    movea.l (a1), a0
.L_5C02:
    moveq #0, d0
    moveq #0, d1
    moveq #0, d2
    moveq #0, d3
    moveq #0, d4
    moveq #0, d5
    moveq #0, d6
.L_5C10:
    move.b (a0)+, d2
    cmpi.b #0x7f, d2
    bhi.w .L_5D82
    move.b (a0)+, d4
    move.b (a0)+, d5
    move.l d2, d7
    add.w d7, d7
    add.w d7, d7
    move.w d7, d3
    andi.w #0xff, d7
    add.w d7, d7
    move.b (a0)+, d3
    add.l d3, d6
    move.b (a0)+, d7
    add.l d7, d1
    andi.b #0x1f, d2
    move.w #0x90, d3
.L_5C3C:
    cmp.w 0x18(a1), d0
    bne.w .L_5D56
    move.l a0, (a1)
    move.l d0, d7
    move.b d2, d0
    lsl.w #0x8, d0
    add.l d7, d0
    move.l d6, d2
    swap d4
    add.b d5, d4
    rts
    .global song_readers
song_readers:
    .space 256, 0x00
.L_5D56:
    subq.b #0x1, 0x18(a1)
    bne.s .L_5D70
    move.l 0x8(a1), (a1)
    move.l d0, d7
    move.b d2, d0
    lsl.w #0x8, d0
    add.l d7, d0
    move.l d6, d2
    swap d4
    add.b d5, d4
    rts
.L_5D70:
    move.l a0, (a1)
.L_5D72:
    move.l d0, d7
    move.b d2, d0
    lsl.w #0x8, d0
    add.l d7, d0
    move.l d6, d2
    swap d4
    add.b d5, d4
    rts
.L_5D82:
    move.l d2, d7
    subi.w #0x80, d7
    add.w d7, d7
    move.w event_table(pc,d7.w), d3
    jmp event_table(pc,d3.w)
    .global event_table
event_table:
    .2byte .L_5F58 - event_table
    .2byte .L_5E92 - event_table
    .2byte .L_5EAE - event_table
    .2byte .L_5ED0 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F24 - event_table
    .2byte .L_5F24 - event_table
    .2byte .L_5F24 - event_table
    .2byte .L_5F24 - event_table
    .2byte .L_5F2E - event_table
    .2byte .L_5F2E - event_table
    .2byte .L_5F2E - event_table
    .2byte .L_5F2E - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5EEC - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5ED6 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5EE0 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
    .2byte .L_5F58 - event_table
.L_5E92:
    moveq #0, d7
    move.b (a0)+, d7
    lsl.w #0x8, d7
    move.b (a0)+, d7
    move.b (a0)+, 0x18(a1)
    move.l a0, 0x8(a1)
    movea.l 0xc(a1), a6
    lea (a6,d7.l), a0
    bra.w .L_5C10
.L_5EAE:
    moveq #0, d7
    move.b (a0)+, d7
    add.l d7, d1
    cmpi.l #0x0, 0x4(a1)
    beq.w .L_5EC8
    movea.l 0x4(a1), a0
    bra.w .L_5C10
.L_5EC8:
    move.l a0, 0x4(a1)
    bra.w .L_5C10
.L_5ED0:
    moveq #1, d0
    bra.w .L_5D72
.L_5ED6:
    move.b (a0)+, d4
    bclr #0x7, d4
    bra.w .L_5EF4
.L_5EE0:
    moveq #0, d4
    move.b (a0)+, d5
    bclr #0x7, d5
    bra.w .L_5EF4
.L_5EEC:
    move.b (a0)+, d4
    move.b (a0)+, d5
    bclr #0x7, d4
.L_5EF4:
    bne.w .L_5F0C
    move.l d2, d3
    andi.b #0xf, d2
    andi.b #0xf0, d3
    moveq #0, d7
    move.b (a0)+, d7
    add.l d7, d1
    bra.w .L_5C3C
.L_5F0C:
    move.l d2, d3
    andi.b #0xf, d2
    bset #0x4, d2
    andi.b #0xf0, d3
    moveq #0, d7
    move.b (a0)+, d7
    add.l d7, d1
    bra.w .L_5C3C
.L_5F24:
    move.w long_times(pc,d7.w), d3
    add.l d3, d6
    bra.w .L_5C10
.L_5F2E:
    move.w long_times(pc,d7.w), d3
    add.l d3, d1
    bra.w .L_5C10
    .global long_times
long_times:
    .2byte 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .2byte 0x0200, 0x0800, 0x1000, 0x2000, 0x0100, 0x0200, 0x0800, 0x1000
.L_5F58:
    move.l #0xff, d0
    bra.w .L_5D72
.L_5F62:
    move.w reader_table(pc,d0.w), d0
    jmp reader_table(pc,d0.w)
    .global reader_table
reader_table:
    .2byte .L_5C00 - reader_table
    .2byte .L_5F72 - reader_table
    .2byte .L_5F8A - reader_table
    .2byte .L_5FB2 - reader_table
.L_5F72:
    adda.w 0x4(a0), a0
    move.l a0, (a1)
    move.l a0, 0xc(a1)
    moveq #0, d7
    move.l d7, 0x4(a1)
    move.b d7, 0x18(a1)
    bra.w .L_5C02
.L_5F8A:
    moveq #0, d0
    movea.l a0, a2
    adda.w 0x4(a0), a2
    move.l a2, 0xc(a1)
    moveq #0, d7
    move.l d7, 0x14(a1)
    move.w 0x6(a0), d7
    beq.w .L_5FAA
    add.l a0, d7
    move.l d7, 0x14(a1)
.L_5FAA:
    lea 0x8(a0), a2
    bra.w .L_5FDC
.L_5FB2:
    moveq #0, d0
    movea.l 0x10(a1), a2
    cmpa.l 0xc(a1), a2
    bne.w .L_5FDC
    cmpi.l #0x0, 0x14(a1)
    bne.w .L_5FD2
    moveq #1, d0
    bra.w .L_5D72
.L_5FD2:
    move.l 0x14(a1), 0x10(a1)
    movea.l 0x10(a1), a2
.L_5FDC:
    move.l (a2)+, d1
    move.l (a2)+, d6
    move.l a2, 0x10(a1)
    bra.w .L_5D72
