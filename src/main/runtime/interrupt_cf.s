/* interrupt_cf: CCE's 06009472-06009477
 * The small routine for interrupt CFh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_cf
interrupt_cf:
    mov #-0x31, r0
    bra .L_06009598
    shll2 r0
