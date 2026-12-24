/* change_state: CCE's 4FA4-4FC7
 * Does start, stop, pause, continue or fade (d7) to a sequence, by the state it's in. */
    .global change_state
change_state:
    bsr.w sequence_memory
    move.l d0, -(a7)
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    adda.w d0, a6
    adda.w d0, a6
    adda.w d0, a6
    move.l (a7)+, d0
    add.b 0x2(a6), d7
    add.w d7, d7
    movea.w state_table(pc,d7.w), a2
    jmp (a2)
