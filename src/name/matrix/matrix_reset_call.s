/* matrix_reset_call: CCE's 06032E5C-06032E6B
 * Calls matrix_reset for r4's caller. */
    .global matrix_reset_call
matrix_reset_call:
    sts.l pr, @-r15
    bsr matrix_reset
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
