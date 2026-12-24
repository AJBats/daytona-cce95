/* slot_in_use: ours
 * If the timer's look for ended voices should leave a slot alone: it plays, or it's reserved. CCE only tested
 * bits 6 and 7, and cleared the word of a reserved slot below 24, which made it free again. a1 is the slot's block.
 * The answer is in the flags: not equal, leave it. Equal, and d0 is 0. */
    .global slot_in_use
slot_in_use:
    /* == Ultimate: tyre sounds == */
    move.w 0x3a(a1), d0
    andi.w #0xc0, d0
    bne.s .L_in_use
    tst.b (a1)
    bmi.s .L_slot_reserved
    tst.w d0
    rts
.L_slot_reserved:
    moveq #1, d0
.L_in_use:
    rts
