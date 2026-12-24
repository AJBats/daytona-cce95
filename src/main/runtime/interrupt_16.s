/* interrupt_16: CCE's 0600901C-06009021
 * The small routine for interrupt 16h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_16
interrupt_16:
    mov #0x16, r0
    bra .L_06009598
    shll2 r0
