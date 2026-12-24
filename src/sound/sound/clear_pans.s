/* clear_pans: CCE's 12E0-1303
 * Sets the pan of every slot to the middle: mono. */
    .global clear_pans
clear_pans:
    moveq #0, d4
    moveq #17, d7
.L_12E4:
    andi.w #0xe0e0, 0x16(a5,d4.w)
    addi.w #0x20, d4
    dbra d7, .L_12E4
    moveq #13, d7
.L_12F4:
    andi.b #0xe0, 0x16(a5,d4.w)
    addi.w #0x20, d4
    dbra d7, .L_12F4
    rts
