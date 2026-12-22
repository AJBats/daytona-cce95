/* unused_spline_weights_call: CCE's 06048050-0604805B
 * Calls unused_spline_weights. Nothing calls it. */
    .global unused_spline_weights_call
unused_spline_weights_call:
    sts.l pr, @-r15
    bsr unused_spline_weights
    nop
    lds.l @r15+, pr
    rts
    mov r5, r0
