/* step_fades: CCE's 2BD4-2C49
 * Every tick: the levels of the 8 sequences on their way. */
    .global step_fades
step_fades:
    moveq #0, d0
    moveq #0, d4
    moveq #7, d7
    movea.l #0x9900, a1
    move.l a2, -(a7)
    movea.w #0x780, a2
.L_2BE6:
    tst.b 0x4c(a1)
    bne.s .L_2C38
    move.w 0x40(a1), d1
    beq.s .L_2C38
    tst.b (a2)
    beq.s .L_2BFA
    bset #0x2, (a2)
.L_2BFA:
    subq.w #0x1, 0x46(a1)
    bne.s .L_2C38
    cmpi.w #0x8000, d1
    beq.s .L_2C38
    tst.b 0x4c(a1)
    bne.s .L_2C38
    add.w 0x48(a1), d1
    move.w d1, 0x48(a1)
    cmp.w 0x42(a1), d1
    bne.s .L_2C2E
    clr.w 0x40(a1)
    bclr #0x2, (a2)
    tst.w d1
    bne.s .L_2C2E
    move.w #0x8000, 0x4a(a1)
    bra.s .L_2C38
.L_2C2E:
    bsr.w apply_level
    move.w 0x44(a1), 0x46(a1)
.L_2C38:
    addi.w #0x200, d0
    adda.w #0x60, a1
    addq.w #0x2, a2
    dbra d7, .L_2BE6
    movea.l (a7)+, a2
    rts
