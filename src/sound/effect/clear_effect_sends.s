/* clear_effect_sends: CCE's 4422-4435
 * What every slot sends to the effects to none. */
    .global clear_effect_sends
clear_effect_sends:
    lea 0x15(a5), a1
    moveq #15, d7
    moveq #0, d0
.L_442A:
    move.b d0, (a1)
    lea 0x20(a1), a1
    dbra d7, .L_442A
    rts
