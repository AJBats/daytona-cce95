/* interrupt_62: CCE's 060091E4-060091E9
 * The small routine for interrupt 62h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_62
interrupt_62:
    mov #0x62, r0
    bra .L_06009598
    shll2 r0
