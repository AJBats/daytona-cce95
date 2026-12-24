/* interrupt_1a: CCE's 06009034-06009039
 * The small routine for interrupt 1Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1a
interrupt_1a:
    mov #0x1A, r0
    bra .L_06009598
    shll2 r0
