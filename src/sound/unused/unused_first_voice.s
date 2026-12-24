/* unused_first_voice: CCE's 4484-44A5
 * Points every slot to the first voice of the first channel's tone bank. */
    .global unused_first_voice
unused_first_voice:
    moveq #0, d5
    movea.l 0x4(a6,d5.w), a1
    moveq #0, d0
    move.w 0x8(a1), d0
    adda.l d0, a1
    addq.l #0x4, a1
    moveq #64, d1
    lea 0x1008(a6), a4
    moveq #31, d7
.L_449C:
    move.l a1, (a4)
    adda.l d1, a4
    dbra d7, .L_449C
    rts
