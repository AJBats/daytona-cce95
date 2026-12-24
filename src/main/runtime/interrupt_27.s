/* interrupt_27: CCE's 06009082-06009087
 * The small routine for interrupt 27h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_27
interrupt_27:
    mov #0x27, r0
    bra .L_06009598
    shll2 r0
