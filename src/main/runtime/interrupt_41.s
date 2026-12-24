/* interrupt_41: CCE's 0600911E-06009123
 * The small routine for interrupt 41h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_41
interrupt_41:
    mov #0x41, r0
    bra .L_06009598
    shll2 r0
