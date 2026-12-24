/* reset_sequences: CCE's 271E-279D
 * Sets the 8 sequences' 16 channels and their volumes to the start. */
    .global reset_sequences
reset_sequences:
    movem.l d0-d7/a0-a1, -(a7)
    movea.l #0x9900, a0
    movea.l a6, a1
    moveq #0, d1
    move.w d1, 0x1800(a6)
    move.w d1, 0x180a(a6)
    moveq #7, d6
.L_2736:
    moveq #0, d1
    move.w d1, 0x40(a0)
    move.w d1, 0x42(a0)
    move.w d1, 0x44(a0)
    move.w d1, 0x46(a0)
    move.w d1, 0x48(a0)
    move.w d1, 0x4a(a0)
    move.w d1, 0x4c(a0)
    moveq #15, d7
.L_2756:
    moveq #0, d1
    move.b d1, 0x0(a1)
    move.b d1, 0x1(a1)
    move.b d1, 0x3(a1)
    move.l d1, 0x4(a1)
    move.w d1, 0x8(a1)
    moveq #127, d1
    move.w d1, 0x10(a1)
    move.w d1, 0x12(a1)
    move.w d1, 0x14(a1)
    move.w d1, 0x18(a1)
    move.w d1, 0x1a(a1)
    move.w a0, d1
    move.l d1, 0x1c(a1)
    adda.w #0x20, a1
    dbra d7, .L_2756
    adda.w #0x60, a0
    dbra d6, .L_2736
    movem.l (a7)+, d0-d7/a0-a1
    rts
