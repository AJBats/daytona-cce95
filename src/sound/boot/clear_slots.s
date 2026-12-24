/* clear_slots: CCE's 43E8-43F7
 * Clears the registers of all slots. */
    .global clear_slots
clear_slots:
    movea.l a5, a0
    moveq #0, d0
    move.w #0xff, d7
.L_43F0:
    move.l d0, (a0)+
    dbra d7, .L_43F0
    rts
