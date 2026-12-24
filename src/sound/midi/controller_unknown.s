/* controller_unknown: CCE's 34FC-3503
 * A controller the driver doesn't know: sets an error bit. */
    .global controller_unknown
controller_unknown:
    bset #0x6, 0x422.w
    rts
