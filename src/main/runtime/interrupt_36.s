/* interrupt_36: CCE's 060090DC-060090E1
 * The small routine for interrupt 36h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_36
interrupt_36:
    mov #0x36, r0
    bra .L_06009598
    shll2 r0
