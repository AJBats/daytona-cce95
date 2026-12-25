/* unused_matrix_turn_along: CCE's 0603FCF0-0603FD07
 * Turns the matrix at r4 to point z along the vector at r5. Nothing calls it. */
    .global unused_matrix_turn_along
unused_matrix_turn_along:
    add #-0x10, r15
    mov r15, r6
    sts.l pr, @-r15
    bsr unused_vector_sines
    nop
    bsr unused_matrix_yaw_sines
    nop
    bsr unused_matrix_pitch_sines
    nop
    lds.l @r15+, pr
    rts
    add #0x10, r15
