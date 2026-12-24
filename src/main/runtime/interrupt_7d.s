/* interrupt_7d: CCE's 06009286-0600928B
 * The small routine for interrupt 7Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7d
interrupt_7d:
    mov #0x7D, r0
    bra .L_06009598
    shll2 r0
