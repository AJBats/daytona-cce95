/* interrupt_2d: CCE's 060090A6-060090AB
 * The small routine for interrupt 2Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2d
interrupt_2d:
    mov #0x2D, r0
    bra .L_06009598
    shll2 r0
