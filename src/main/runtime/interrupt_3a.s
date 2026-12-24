/* interrupt_3a: CCE's 060090F4-060090F9
 * The small routine for interrupt 3Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3a
interrupt_3a:
    mov #0x3A, r0
    bra .L_06009598
    shll2 r0
