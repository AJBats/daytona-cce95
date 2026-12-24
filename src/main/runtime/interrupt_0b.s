/* interrupt_0b: CCE's 06008FDA-06008FDF
 * The small routine for interrupt 0Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0b
interrupt_0b:
    mov #0xB, r0
    bra .L_06009598
    shll2 r0
