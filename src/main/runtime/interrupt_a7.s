/* interrupt_a7: CCE's 06009382-06009387
 * The small routine for interrupt A7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a7
interrupt_a7:
    mov #-0x59, r0
    bra .L_06009598
    shll2 r0
