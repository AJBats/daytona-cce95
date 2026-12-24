/* interrupt_2a: CCE's 06009094-06009099
 * The small routine for interrupt 2Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2a
interrupt_2a:
    mov #0x2A, r0
    bra .L_06009598
    shll2 r0
