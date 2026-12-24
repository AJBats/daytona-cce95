/* reserved_slots: ours
 * The slots reserve_slots keeps from the sequences: the last 8 as in CCE, 13 (from 19) with our tyre sounds, 16
 * (from 16) with our sounds for two players. a3 is slot 0's block and comes back as the first one's, d7 is their
 * number less 1. */
    .global reserved_slots
reserved_slots:
    /* == Ultimate: tyre sounds == */
    lea 0x600(a3), a3
    moveq #7, d7
    cmpi.l #0x44555341, 0xb1c0.l
    bne.s .L_not_one_player
    lea -0x140(a3), a3
    moveq #12, d7
    rts
.L_not_one_player:
    cmpi.l #0x44555332, 0xb1c0.l
    bne.s .L_reserved
    lea -0x200(a3), a3
    moveq #15, d7
.L_reserved:
    rts
