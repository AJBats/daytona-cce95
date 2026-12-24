/* interrupt_48: CCE's 06009148-0600914D
 * The small routine for interrupt 48h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_48
interrupt_48:
    mov #0x48, r0
    bra .L_06009598
    shll2 r0
