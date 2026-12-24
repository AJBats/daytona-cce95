/* clear_status: CCE's 43F8-4407
 * Clears the 16 bytes at 0x780, a state and an error for each sequence. */
    .global clear_status
clear_status:
    moveq #0, d0
    lea 0x780.w, a0
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    rts
