/* interrupt_e7: CCE's 06009502-06009507
 * The small routine for interrupt E7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e7
interrupt_e7:
    mov #-0x19, r0
    bra .L_06009598
    shll2 r0
