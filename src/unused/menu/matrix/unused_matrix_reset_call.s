/* unused_matrix_reset_call: CCE's 06037B04-06037B13
 * Calls matrix_reset for r4's caller. Nothing calls it. */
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
