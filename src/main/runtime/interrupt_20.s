/* interrupt_20: CCE's 06009058-0600905D
 * The small routine for interrupt 20h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_20
interrupt_20:
    mov #0x20, r0
    bra .L_06009598
    shll2 r0
