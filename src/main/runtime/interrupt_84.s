/* interrupt_84: CCE's 060092B0-060092B5
 * The small routine for interrupt 84h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_84
interrupt_84:
    mov #-0x7C, r0
    bra .L_06009598
    shll2 r0
