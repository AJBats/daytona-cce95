/* interrupt_a8: CCE's 06009388-0600938D
 * The small routine for interrupt A8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a8
interrupt_a8:
    mov #-0x58, r0
    bra .L_06009598
    shll2 r0
