/* interrupt_59: CCE's 060091AE-060091B3
 * The small routine for interrupt 59h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_59
interrupt_59:
    mov #0x59, r0
    bra .L_06009598
    shll2 r0
