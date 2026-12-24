/* interrupt_e9: CCE's 0600950E-06009513
 * The small routine for interrupt E9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e9
interrupt_e9:
    mov #-0x17, r0
    bra .L_06009598
    shll2 r0
