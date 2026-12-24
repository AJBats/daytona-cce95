/* interrupt_2e: CCE's 060090AC-060090B1
 * The small routine for interrupt 2Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2e
interrupt_2e:
    mov #0x2E, r0
    bra .L_06009598
    shll2 r0
