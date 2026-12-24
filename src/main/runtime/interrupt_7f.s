/* interrupt_7f: CCE's 06009292-06009297
 * The small routine for interrupt 7Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7f
interrupt_7f:
    mov #0x7F, r0
    bra .L_06009598
    shll2 r0
