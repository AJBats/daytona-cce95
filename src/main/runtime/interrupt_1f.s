/* interrupt_1f: CCE's 06009052-06009057
 * The small routine for interrupt 1Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1f
interrupt_1f:
    mov #0x1F, r0
    bra .L_06009598
    shll2 r0
