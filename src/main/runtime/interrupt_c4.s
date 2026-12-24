/* interrupt_c4: CCE's 06009430-06009435
 * The small routine for interrupt C4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c4
interrupt_c4:
    mov #-0x3C, r0
    bra .L_06009598
    shll2 r0
