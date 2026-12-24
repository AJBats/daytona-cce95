/* interrupt_55: CCE's 06009196-0600919B
 * The small routine for interrupt 55h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_55
interrupt_55:
    mov #0x55, r0
    bra .L_06009598
    shll2 r0
