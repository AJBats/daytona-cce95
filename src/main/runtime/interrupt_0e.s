/* interrupt_0e: CCE's 06008FEC-06008FF1
 * The small routine for interrupt 0Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0e
interrupt_0e:
    mov #0xE, r0
    bra .L_06009598
    shll2 r0
