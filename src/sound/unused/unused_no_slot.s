/* unused_no_slot: CCE's 3C56-3D07
 * Notes error 8C and goes on with the search. Nothing leads to its start. */
    .global unused_no_slot
unused_no_slot:
    move.b #0x8c, d0
    bsr.w report_note_error
    addq.w #0x1, 0x7f2.w
.L_3C62:
    lea 0x1000(a6), a4
    moveq #31, d6
    moveq #0, d0
    moveq #0, d1
    moveq #0, d2
    moveq #0, d4
    move.w 0x3e(a4), d1
    moveq #0, d3
    cmpi.w #0x1000, d1
    bls.s .L_3C84
    cmpi.w #0xf000, d1
    bcc.s .L_3C84
    bra.s .L_3C8A
.L_3C84:
    move.w #0x8000, d3
    add.w d3, d1
.L_3C8A:
    move.w 0x3e(a4,d2.w), d0
    add.w d3, d0
    cmp.w d1, d0
    bcs.s .L_3CA4
    move.w d0, d1
    move.w 0x3a(a4,d2.w), d0
    andi.w #0xffc0, d0
    bne.s .L_3CA4
    move.w d2, d4
    bra.s .L_3CB6
.L_3CA4:
    addi.w #0x40, d2
    dbra d6, .L_3C8A
    move.b #0x99, d0
    bsr.w report_note_error
    rts
.L_3CB6:
    lea 0x1000(a6), a4
    adda.w d4, a4
    movea.l #0x100000, a5
    lsr.w #0x1, d4
    adda.w d4, a5
    add.w d4, d4
    ori.b #0x1f, 0xb(a5)
    ori.w #0x8, 0x3a(a4)
    move.w #0x1000, 0x3c(a4)
    bsr.w set_up_slot
    move.b (a5), d0
    andi.b #0x7, d0
    ori.b #0x18, d0
    move.b d0, (a5)
    addq.w #0x8, a3
    subq.w #0x1, d7
    beq.s .L_3CF4
    bra.w .L_3BE0
.L_3CF4:
    movea.l #0x100000, a5
    lea 0x1000(a6), a4
    move.b (a5), d0
    ori.b #0x10, d0
    move.b d0, (a5)
    rts
