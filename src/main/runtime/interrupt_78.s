/* interrupt_78: CCE's 06009268-0600926D
 * The small routine for interrupt 78h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_78
interrupt_78:
    mov #0x78, r0
    bra .L_06009598
    shll2 r0
