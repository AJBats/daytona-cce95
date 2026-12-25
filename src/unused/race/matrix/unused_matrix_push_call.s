/* unused_matrix_push_call: CCE's 06044DA8-06044DB7
 * Calls matrix_push. Nothing calls it. */
    .global unused_matrix_push_call
unused_matrix_push_call:
    sts.l pr, @-r15
    bsr matrix_push
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
