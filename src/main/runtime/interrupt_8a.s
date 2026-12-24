/* interrupt_8a: CCE's 060092D4-060092D9
 * The small routine for interrupt 8Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8a
interrupt_8a:
    mov #-0x76, r0
    bra .L_06009598
    shll2 r0
