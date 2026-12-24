/* interrupt_5a: CCE's 060091B4-060091B9
 * The small routine for interrupt 5Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5a
interrupt_5a:
    mov #0x5A, r0
    bra .L_06009598
    shll2 r0
