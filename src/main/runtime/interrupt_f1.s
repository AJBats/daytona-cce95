/* interrupt_f1: CCE's 0600953E-06009543
 * The small routine for interrupt F1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f1
interrupt_f1:
    mov #-0xF, r0
    bra .L_06009598
    shll2 r0
