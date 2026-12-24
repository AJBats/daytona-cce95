/* interrupt_17: CCE's 06009022-06009027
 * The small routine for interrupt 17h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_17
interrupt_17:
    mov #0x17, r0
    bra .L_06009598
    shll2 r0
