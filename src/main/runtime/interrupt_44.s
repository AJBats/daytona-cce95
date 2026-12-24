/* interrupt_44: CCE's 06009130-06009135
 * The small routine for interrupt 44h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_44
interrupt_44:
    mov #0x44, r0
    bra .L_06009598
    shll2 r0
