/* interrupt_82: CCE's 060092A4-060092A9
 * The small routine for interrupt 82h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_82
interrupt_82:
    mov #-0x7E, r0
    bra .L_06009598
    shll2 r0
