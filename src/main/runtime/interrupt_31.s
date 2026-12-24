/* interrupt_31: CCE's 060090BE-060090C3
 * The small routine for interrupt 31h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_31
interrupt_31:
    mov #0x31, r0
    bra .L_06009598
    shll2 r0
