/* unused_spline_weights_call: CCE's 0602D46C-0602D477
 * Calls spline_weights. */
    .global unused_spline_weights_call
unused_spline_weights_call:
    sts.l pr, @-r15
    bsr unused_spline_weights
    nop
    lds.l @r15+, pr
    rts
    mov r5, r0
