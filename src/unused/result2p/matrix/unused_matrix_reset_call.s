/* unused_matrix_reset_call: CCE's 0602A180-0602A18F
 * Calls matrix_reset for r4's caller. */
    .global unused_matrix_reset_call
unused_matrix_reset_call:
    sts.l pr, @-r15
    bsr unused_matrix_reset
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
