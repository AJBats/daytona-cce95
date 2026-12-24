/* interrupt_c2: CCE's 06009424-06009429
 * The small routine for interrupt C2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c2
interrupt_c2:
    mov #-0x3E, r0
    bra .L_06009598
    shll2 r0
