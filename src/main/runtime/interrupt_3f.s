/* interrupt_3f: CCE's 06009112-06009117
 * The small routine for interrupt 3Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3f
interrupt_3f:
    mov #0x3F, r0
    bra .L_06009598
    shll2 r0
