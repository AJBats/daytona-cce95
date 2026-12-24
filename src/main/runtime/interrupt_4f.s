/* interrupt_4f: CCE's 06009172-06009177
 * The small routine for interrupt 4Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4f
interrupt_4f:
    mov #0x4F, r0
    bra .L_06009598
    shll2 r0
