/* interrupt_29: CCE's 0600908E-06009093
 * The small routine for interrupt 29h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_29
interrupt_29:
    mov #0x29, r0
    bra .L_06009598
    shll2 r0
