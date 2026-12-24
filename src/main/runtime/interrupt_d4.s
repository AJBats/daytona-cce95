/* interrupt_d4: CCE's 06009490-06009495
 * The small routine for interrupt D4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d4
interrupt_d4:
    mov #-0x2C, r0
    bra .L_06009598
    shll2 r0
