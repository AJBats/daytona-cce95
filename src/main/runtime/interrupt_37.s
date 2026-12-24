/* interrupt_37: CCE's 060090E2-060090E7
 * The small routine for interrupt 37h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_37
interrupt_37:
    mov #0x37, r0
    bra .L_06009598
    shll2 r0
