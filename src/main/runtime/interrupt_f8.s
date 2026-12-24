/* interrupt_f8: CCE's 06009568-0600956D
 * The small routine for interrupt F8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f8
interrupt_f8:
    mov #-0x8, r0
    bra .L_06009598
    shll2 r0
