/* interrupt_26: CCE's 0600907C-06009081
 * The small routine for interrupt 26h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_26
interrupt_26:
    mov #0x26, r0
    bra .L_06009598
    shll2 r0
