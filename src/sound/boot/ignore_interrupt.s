/* ignore_interrupt: CCE's 1780-1789
 * An interrupt that has nothing to do: saves and restores the registers. */
    .global ignore_interrupt
ignore_interrupt:
    movem.l d0-d7/a0-a6, -(a7)
    movem.l (a7)+, d0-d7/a0-a6
    rte
