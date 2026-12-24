/* interrupt_f3: CCE's 0600954A-0600954F
 * The small routine for interrupt F3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f3
interrupt_f3:
    mov #-0xD, r0
    bra .L_06009598
    shll2 r0
