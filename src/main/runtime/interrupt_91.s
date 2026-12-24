/* interrupt_91: CCE's 060092FE-06009303
 * The small routine for interrupt 91h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_91
interrupt_91:
    mov #-0x6F, r0
    bra .L_06009598
    shll2 r0
