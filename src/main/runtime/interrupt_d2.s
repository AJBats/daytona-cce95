/* interrupt_d2: CCE's 06009484-06009489
 * The small routine for interrupt D2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d2
interrupt_d2:
    mov #-0x2E, r0
    bra .L_06009598
    shll2 r0
