/* interrupt_f9: CCE's 0600956E-06009573
 * The small routine for interrupt F9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f9
interrupt_f9:
    mov #-0x7, r0
    bra .L_06009598
    shll2 r0
