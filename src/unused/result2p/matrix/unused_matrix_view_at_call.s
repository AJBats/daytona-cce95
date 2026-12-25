/* unused_matrix_view_at_call: CCE's 0602A5C6-0602A5D7
 * Calls matrix_view_at. */
    .global unused_matrix_view_at_call
unused_matrix_view_at_call:
    sts.l pr, @-r15
    mov.l r8, @-r15
    bsr FUN_0602A5DA
    mov r5, r8
    mov r4, r0
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
