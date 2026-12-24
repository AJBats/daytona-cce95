/* interrupt_99: CCE's 0600932E-06009333
 * The small routine for interrupt 99h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_99
interrupt_99:
    mov #-0x67, r0
    bra .L_06009598
    shll2 r0
