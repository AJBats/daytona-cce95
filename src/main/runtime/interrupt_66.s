/* interrupt_66: CCE's 060091FC-06009201
 * The small routine for interrupt 66h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_66
interrupt_66:
    mov #0x66, r0
    bra .L_06009598
    shll2 r0
