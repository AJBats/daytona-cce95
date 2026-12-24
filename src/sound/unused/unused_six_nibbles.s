/* unused_six_nibbles: CCE's 3274-32AF
 * Six nibbles from a0 into an address, a1. Carry says it's outside sound memory. */
    .global unused_six_nibbles
unused_six_nibbles:
    moveq #0, d2
    moveq #15, d0
    moveq #5, d3
.L_327A:
    lsl.l #0x4, d2
    move.b (a0)+, d1
    and.b d0, d1
    or.b d1, d2
    dbra d3, .L_327A
    movea.l d2, a1
    cmpi.l #0x101000, d2
    bcc.w .L_32AA
    cmpi.l #0x80000, d2
    bls.w .L_32AA
    cmpi.l #0x100000, d2
    bcs.w .L_32AA
    or.w d0, d0
    rts
.L_32AA:
    ori.b #0x1, ccr
    rts
