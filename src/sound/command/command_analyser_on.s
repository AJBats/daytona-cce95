/* command_analyser_on: CCE's 21C2-21C9
 * Command A: starts the volume analyser. */
    .global command_analyser_on
command_analyser_on:
    jsr analyser_on(pc)
    or.w d0, d0
    rts
