/* interrupt_bd: CCE's 06009406-0600940B
 * The small routine for interrupt BDh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_bd
interrupt_bd:
    mov #-0x43, r0
    bra .L_06009598
    shll2 r0
