/* interrupt_f7: CCE's 06009562-06009567
 * The small routine for interrupt F7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f7
interrupt_f7:
    mov #-0x9, r0
    bra .L_06009598
    shll2 r0
