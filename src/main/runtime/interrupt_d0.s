/* interrupt_d0: CCE's 06009478-0600947D
 * The small routine for interrupt D0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d0
interrupt_d0:
    mov #-0x30, r0
    bra .L_06009598
    shll2 r0
