/* interrupt_cc: CCE's 06009460-06009465
 * The small routine for interrupt CCh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_cc
interrupt_cc:
    mov #-0x34, r0
    bra .L_06009598
    shll2 r0
