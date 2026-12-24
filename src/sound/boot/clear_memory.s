/* clear_memory: CCE's 44A6-4503
 * Clears the driver's memory from 0x7000 and numbers the slots. */
    .global clear_memory
clear_memory:
    move.l #0xbf0, d7
    moveq #0, d0
    movea.l a6, a0
.L_44B0:
    move.l d0, (a0)+
    dbra d7, .L_44B0
    moveq #0, d2
    lea 0x18c0(a6), a1
    moveq #3, d7
.L_44BE:
    moveq #7, d6
.L_44C0:
    andi.w #0x3e, d2
    move.w d0, (a1,d2.w)
    addi.w #0x40, d0
    addq.w #0x8, d2
    dbra d6, .L_44C0
    subi.w #0x3e, d2
    dbra d7, .L_44BE
    move.w #0x20, 0x182a(a6)
    lea 0x1890(a6), a3
    moveq #0, d0
    moveq #15, d7
.L_44E8:
    move.b d0, (a3)+
    addq.b #0x1, d0
    dbra d7, .L_44E8
    lea 0x2000(a6), a2
    move.w #0xff, d7
    moveq #0, d0
.L_44FA:
    move.l d0, (a2)+
    dbra d7, .L_44FA
    bra.w .L_1D0C
