/* apply_level: CCE's 2C4A-2CBF
 * Writes the level of every slot a sequence plays. */
    .global apply_level
apply_level:
    movem.l d0-d7/a0-a1, -(a7)
    move.l d0, d1
    moveq #0, d2
    moveq #15, d3
.L_2C54:
    move.w 0x1a(a6,d0.w), d6
    move.w 0x48(a1), d5
    eori.w #0x80, d5
    ext.w d5
    add.w d5, d6
    bmi.s .L_2C6E
    cmpi.w #0x100, d6
    bcc.s .L_2C6E
    bra.s .L_2C72
.L_2C6E:
    tst.w d6
    spl d6
.L_2C72:
    not.b d6
    moveq #31, d7
    moveq #0, d4
    lea 0x1000(a6), a0
.L_2C7C:
    cmp.w 0x6(a0,d4.w), d1
    bne.s .L_2CA8
    cmp.b 0x2(a0,d4.w), d2
    bne.s .L_2CA8
    btst #0x7, 0x34(a0,d4.w)
    bne.s .L_2CA8
    btst #0x7, (a0,d4.w)
    bne.s .L_2CA8
    btst #0x0, 0x5(a0,d4.w)
    beq.s .L_2CA8
    lsr.w #0x1, d4
    move.b d6, 0xd(a5,d4.w)
    add.w d4, d4
.L_2CA8:
    addi.w #0x40, d4
    dbra d7, .L_2C7C
    addi.w #0x20, d0
    addq.w #0x1, d2
    dbra d3, .L_2C54
    movem.l (a7)+, d0-d7/a0-a1
    rts
