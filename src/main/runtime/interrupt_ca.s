/* interrupt_ca: CCE's 06009454-06009459
 * The small routine for interrupt CAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ca
interrupt_ca:
    mov #-0x36, r0
    bra .L_06009598
    shll2 r0
