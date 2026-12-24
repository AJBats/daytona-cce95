/* interrupt_98: CCE's 06009328-0600932D
 * The small routine for interrupt 98h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_98
interrupt_98:
    mov #-0x68, r0
    bra .L_06009598
    shll2 r0
