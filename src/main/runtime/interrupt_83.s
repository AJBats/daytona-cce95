/* interrupt_83: CCE's 060092AA-060092AF
 * The small routine for interrupt 83h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_83
interrupt_83:
    mov #-0x7D, r0
    bra .L_06009598
    shll2 r0
