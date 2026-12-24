/* start_song: CCE's 52B6-5445
 * Starts a song on a sequence: checks the resolution and the tempo, and reads the first event. */
    .global start_song
start_song:
    movem.l d0-d2/a0, -(a7)
    move.b #0x0, (a6)
    move.b #0x1, d7
    bsr.w end_notes
    move.b #0x0, 0x20(a6)
    movem.l (a7)+, d0-d2/a0
    .global start_song_stopped
start_song_stopped:
    andi.l #0x7, d0
    andi.l #0x1f, d1
    andi.l #0x1, d2
    move.b d0, 0x1(a6)
    move.b d1, 0x4(a6)
    move.b d2, 0x5(a6)
    move.l a0, 0x10(a6)
    move.b #0x1, 0x2(a6)
    btst #0x4, (a6)
    beq.w .L_5306
    move.b #0x2, 0x2(a6)
.L_5306:
    move.b #0x0, 0x3(a6)
    bsr.w report_state
    lsl.l #0x1, d0
    movea.w #0x700, a1
    adda.l d0, a1
    lea 0x80(a1), a2
    move.l a2, 0x3c(a6)
    lea 0xb0(a1), a2
    move.l a2, 0x38(a6)
    move.w #0x0, (a2)
    move.w (a0), d0
    cmpi.w #0x18, d0
    bcs.w .L_5420
    cmpi.w #0x3c1, d0
    bcc.w .L_5420
    move.w d0, 0x6(a6)
    move.b #0x0, 0x20(a6)
    moveq #2, d0
    clr.l d1
    move.b 0x1(a6), d1
    movea.l 0x10(a6), a0
    movem.l a4-a6, -(a7)
    bsr.w read_song
    movem.l (a7)+, a4-a6
    cmpi.b #0x0, d0
    beq.w .L_536C
    bra.w .L_5434
.L_536C:
    cmpi.l #0x30d40, d2
    bcs.w .L_543C
    cmpi.l #0x16e361, d2
    bcc.w .L_543C
    move.l d1, 0xc(a6)
    move.l d2, 0x8(a6)
    lsl.l #0x8, d1
    move.l d1, 0x1c(a6)
    move.w 0x6(a6), d0
    divu d0, d2
    move.l #0x7d000, d0
    divu d2, d0
    andi.l #0xffff, d0
    move.l d0, 0x14(a6)
    move.l d0, 0x30(a6)
    moveq #0, d0
    move.b d0, 0x21(a6)
    move.w d0, 0x36(a6)
    moveq #1, d0
    clr.l d1
    move.b 0x1(a6), d1
    movea.l 0x10(a6), a0
    movem.l a4-a6, -(a7)
    bsr.w read_song
    movem.l (a7)+, a4-a6
    cmpi.b #0x0, d0
    beq.w .L_53E0
    cmpi.b #0x1, d0
    beq.w .L_542A
    bra.w .L_5434
.L_53E0:
    andi.b #0xf0, d3
    move.b d3, 0x2d(a6)
    move.b d4, 0x2f(a6)
    swap d4
    move.b d4, 0x2e(a6)
    lsl.l #0x8, d1
    lsl.l #0x8, d2
    move.l d1, 0x18(a6)
    move.l d2, 0x28(a6)
    lsr.w #0x8, d0
    move.w d0, d3
    andi.b #0xf, d0
    or.b d0, 0x2d(a6)
    lsr.w #0x4, d3
    andi.b #0x1, d3
    move.b d3, 0x2c(a6)
    andi.b #0x10, (a6)
    ori.b #0x80, (a6)
    or.w d0, d0
    rts
.L_5420:
    move.b #0x80, 0x3(a6)
    bra.w song_refused
.L_542A:
    move.b #0x82, 0x3(a6)
    bra.w song_refused
.L_5434:
    move.b d0, 0x3(a6)
    bra.w song_refused
.L_543C:
    move.b #0x83, 0x3(a6)
    bra.w song_refused
