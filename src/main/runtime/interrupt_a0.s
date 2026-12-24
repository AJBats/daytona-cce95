/* interrupt_a0: CCE's 06009358-0600935D
 * The small routine for interrupt A0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a0
interrupt_a0:
    mov #-0x60, r0
    bra .L_06009598
    shll2 r0
