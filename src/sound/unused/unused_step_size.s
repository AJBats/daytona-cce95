/* unused_step_size: CCE's 5BCC-5BF3
 * The difference of two bytes, over d2. Nothing leads to it. */
    .global unused_step_size
unused_step_size:
    movem.l d0-d1, -(a7)
    cmp.b d0, d1
    bcc.w .L_5BDC
    sub.b d1, d0
    move.b d0, d1
    bra.s .L_5BDE
.L_5BDC:
    sub.b d0, d1
.L_5BDE:
    lsl.w #0x8, d1
    andi.l #0x7fff, d1
    andi.w #0xff, d2
    divu d2, d1
    move.w d1, d2
    movem.l (a7)+, d0-d1
    rts
