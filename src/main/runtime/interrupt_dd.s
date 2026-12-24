/* interrupt_dd: CCE's 060094C6-060094CB
 * The small routine for interrupt DDh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_dd
interrupt_dd:
    mov #-0x23, r0
    bra .L_06009598
    shll2 r0
