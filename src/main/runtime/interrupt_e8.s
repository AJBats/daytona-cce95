/* interrupt_e8: CCE's 06009508-0600950D
 * The small routine for interrupt E8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e8
interrupt_e8:
    mov #-0x18, r0
    bra .L_06009598
    shll2 r0
