/* interrupt_32: CCE's 060090C4-060090C9
 * The small routine for interrupt 32h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_32
interrupt_32:
    mov #0x32, r0
    bra .L_06009598
    shll2 r0
