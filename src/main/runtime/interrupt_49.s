/* interrupt_49: CCE's 0600914E-06009153
 * The small routine for interrupt 49h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_49
interrupt_49:
    mov #0x49, r0
    bra .L_06009598
    shll2 r0
