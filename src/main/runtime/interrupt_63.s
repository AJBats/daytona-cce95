/* interrupt_63: CCE's 060091EA-060091EF
 * The small routine for interrupt 63h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_63
interrupt_63:
    mov #0x63, r0
    bra .L_06009598
    shll2 r0
