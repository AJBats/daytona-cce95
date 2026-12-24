/* interrupt_f2: CCE's 06009544-06009549
 * The small routine for interrupt F2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f2
interrupt_f2:
    mov #-0xE, r0
    bra .L_06009598
    shll2 r0
