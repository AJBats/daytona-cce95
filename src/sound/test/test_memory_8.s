/* test_memory_8: CCE's 27DC-2817
 * Tests 8 Mbit of sound memory. The number that passed goes to 0x418. */
    .global test_memory_8
test_memory_8:
    moveq #14, d6
.L_27DE:
    move.w sr, -(a7)
    move.w #0x2700, sr
    lea 0x100000.l, a5
    lea 0x700(a5), a0
    move.w #0x13f, d7
    moveq #0, d0
.L_27F4:
    move.l d0, (a0)+
    dbra d7, .L_27F4
    move.w #0x7fff, d3
    lea 0x10000.l, a0
.L_2804:
    jsr test_64k(pc)
    bcs.s .L_2810
    dbra d6, .L_2804
    addq.w #0x1, d3
.L_2810:
    move.w d3, 0x418.w
    move.w (a7)+, sr
    rts
