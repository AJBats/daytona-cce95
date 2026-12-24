/* test_64k: CCE's 2818-2845
 * Writes and reads back 64 KB. Carry says it failed. */
    .global test_64k
test_64k:
    move.l #0x55555555, d1
    move.l #0xaaaaaaaa, d2
    move.w #0x3fff, d7
.L_2828:
    move.l (a0), d0
    move.l d1, (a0)
    cmp.l (a0), d1
    bne.s .L_2840
    move.l d2, (a0)
    cmp.l (a0), d2
    bne.s .L_2840
    move.l d0, (a0)+
    dbra d7, .L_2828
    or.w d0, d0
    rts
.L_2840:
    ori.b #0x1, ccr
    rts
