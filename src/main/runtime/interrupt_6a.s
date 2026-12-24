/* interrupt_6a: CCE's 06009214-06009219
 * The small routine for interrupt 6Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6a
interrupt_6a:
    mov #0x6A, r0
    bra .L_06009598
    shll2 r0
