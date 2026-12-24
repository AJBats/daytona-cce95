/* interrupt_c0: CCE's 06009418-0600941D
 * The small routine for interrupt C0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c0
interrupt_c0:
    mov #-0x40, r0
    bra .L_06009598
    shll2 r0
