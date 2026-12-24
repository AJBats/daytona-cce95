/* command_analyser_off: CCE's 21CA-21D1
 * Command B: stops the volume analyser. */
    .global command_analyser_off
command_analyser_off:
    jsr analyser_off(pc)
    or.w d0, d0
    rts
