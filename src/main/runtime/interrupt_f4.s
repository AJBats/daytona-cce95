/* interrupt_f4: CCE's 06009550-06009555
 * The small routine for interrupt F4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f4
interrupt_f4:
    mov #-0xC, r0
    bra .L_06009598
    shll2 r0
