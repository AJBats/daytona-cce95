/* interrupt_ea: CCE's 06009514-06009519
 * The small routine for interrupt EAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ea
interrupt_ea:
    mov #-0x16, r0
    bra .L_06009598
    shll2 r0
