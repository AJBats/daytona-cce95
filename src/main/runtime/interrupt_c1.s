/* interrupt_c1: CCE's 0600941E-06009423
 * The small routine for interrupt C1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c1
interrupt_c1:
    mov #-0x3F, r0
    bra .L_06009598
    shll2 r0
