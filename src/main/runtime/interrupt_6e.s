/* interrupt_6e: CCE's 0600922C-06009231
 * The small routine for interrupt 6Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6e
interrupt_6e:
    mov #0x6E, r0
    bra .L_06009598
    shll2 r0
