/* interrupt_dc: CCE's 060094C0-060094C5
 * The small routine for interrupt DCh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_dc
interrupt_dc:
    mov #-0x24, r0
    bra .L_06009598
    shll2 r0
