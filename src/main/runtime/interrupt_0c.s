/* interrupt_0c: CCE's 06008FE0-06008FE5
 * The small routine for interrupt 0Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0c
interrupt_0c:
    mov #0xC, r0
    bra .L_06009598
    shll2 r0
