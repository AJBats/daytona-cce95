/* interrupt_47: CCE's 06009142-06009147
 * The small routine for interrupt 47h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_47
interrupt_47:
    mov #0x47, r0
    bra .L_06009598
    shll2 r0
