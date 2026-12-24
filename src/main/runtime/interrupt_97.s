/* interrupt_97: CCE's 06009322-06009327
 * The small routine for interrupt 97h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_97
interrupt_97:
    mov #-0x69, r0
    bra .L_06009598
    shll2 r0
