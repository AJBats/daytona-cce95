/* command_filter: CCE's 267E-2687
 * Command 12: puts a filter of the table in the DSP's coefficients. */
    .global command_filter
command_filter:
    move.b (a0)+, d0
    move.b (a0)+, d1
    bsr.w set_filter
    rts
