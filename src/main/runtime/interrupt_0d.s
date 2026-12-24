/* interrupt_0d: CCE's 06008FE6-06008FEB
 * The small routine for interrupt 0Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0d
interrupt_0d:
    mov #0xD, r0
    bra .L_06009598
    shll2 r0
