/* interrupt_40: CCE's 06009118-0600911D
 * The small routine for interrupt 40h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_40
interrupt_40:
    mov #0x40, r0
    bra .L_06009598
    shll2 r0
