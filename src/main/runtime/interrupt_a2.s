/* interrupt_a2: CCE's 06009364-06009369
 * The small routine for interrupt A2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a2
interrupt_a2:
    mov #-0x5E, r0
    bra .L_06009598
    shll2 r0
