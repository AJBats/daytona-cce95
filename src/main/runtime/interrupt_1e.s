/* interrupt_1e: CCE's 0600904C-06009051
 * The small routine for interrupt 1Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1e
interrupt_1e:
    mov #0x1E, r0
    bra .L_06009598
    shll2 r0
