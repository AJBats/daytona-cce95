/* interrupt_18: CCE's 06009028-0600902D
 * The small routine for interrupt 18h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_18
interrupt_18:
    mov #0x18, r0
    bra .L_06009598
    shll2 r0
