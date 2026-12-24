/* interrupt_0a: CCE's 06008FD4-06008FD9
 * The small routine for interrupt 0Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0a
interrupt_0a:
    mov #0xA, r0
    bra .L_06009598
    shll2 r0
