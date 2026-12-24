/* interrupt_45: CCE's 06009136-0600913B
 * The small routine for interrupt 45h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_45
interrupt_45:
    mov #0x45, r0
    bra .L_06009598
    shll2 r0
