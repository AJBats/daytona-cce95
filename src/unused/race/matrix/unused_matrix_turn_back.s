/* unused_matrix_turn_back: CCE's 0603FD08-0603FD1F
 * The turn back from unused_matrix_turn_along. Nothing calls it. */
    .global unused_matrix_turn_back
unused_matrix_turn_back:
    add #-0x10, r15
    mov r15, r6
    sts.l pr, @-r15
    bsr unused_vector_sines_back
    nop
    bsr unused_matrix_pitch_sines
    nop
    bsr unused_matrix_yaw_sines
    nop
    lds.l @r15+, pr
    rts
    add #0x10, r15
