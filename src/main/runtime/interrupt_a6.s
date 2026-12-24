/* interrupt_a6: CCE's 0600937C-06009381
 * The small routine for interrupt A6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a6
interrupt_a6:
    mov #-0x5A, r0
    bra .L_06009598
    shll2 r0
