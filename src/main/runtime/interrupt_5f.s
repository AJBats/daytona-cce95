/* interrupt_5f: CCE's 060091D2-060091D7
 * The small routine for interrupt 5Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5f
interrupt_5f:
    mov #0x5F, r0
    bra .L_06009598
    shll2 r0
