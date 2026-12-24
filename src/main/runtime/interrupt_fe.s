/* interrupt_fe: CCE's 0600958C-06009591
 * The small routine for interrupt FEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_fe
interrupt_fe:
    mov #-0x2, r0
    bra .L_06009598
    shll2 r0
