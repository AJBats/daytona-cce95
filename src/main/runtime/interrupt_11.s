/* interrupt_11: CCE's 06008FFE-06009003
 * The small routine for interrupt 11h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_11
interrupt_11:
    mov #0x11, r0
    bra .L_06009598
    shll2 r0
