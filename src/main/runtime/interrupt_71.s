/* interrupt_71: CCE's 0600923E-06009243
 * The small routine for interrupt 71h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_71
interrupt_71:
    mov #0x71, r0
    bra .L_06009598
    shll2 r0
