/* interrupt_24: CCE's 06009070-06009075
 * The small routine for interrupt 24h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_24
interrupt_24:
    mov #0x24, r0
    bra .L_06009598
    shll2 r0
