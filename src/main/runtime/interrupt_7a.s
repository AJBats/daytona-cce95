/* interrupt_7a: CCE's 06009274-06009279
 * The small routine for interrupt 7Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7a
interrupt_7a:
    mov #0x7A, r0
    bra .L_06009598
    shll2 r0
