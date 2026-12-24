/* interrupt_a5: CCE's 06009376-0600937B
 * The small routine for interrupt A5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a5
interrupt_a5:
    mov #-0x5B, r0
    bra .L_06009598
    shll2 r0
